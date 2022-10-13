From: "maxhille" <maxhille@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nautilus doesn't know how to open files, unless launched from terminal first
Date: Thu, 13 Oct 2022 10:27:38 +0000
Message-ID: <177900.c1277387698@nixpkgs.nixlore.dev>
In-Reply-To: <177900@nixpkgs.nixlore.dev>
References: <177900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177900#issuecomment-1277387698
X-GitHub-Login: maxhille
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had the same problem since a while and investigated quite a bit. I expected it has to do with some Gnome/Dbus/Env problem (just because there are tons of those with Sway and NixOS).

I basically rebuilt my sway setup to try to debug this problem and use up to date Nix packages (I did not use `programs.sway` before). So now I am basically running Sway like suggested in the NixOS repo and Greetd wiki. Note that I have to run Sway from Greetd via `dbus-run-session sway` although `programs.sway` with `base = true` should do this but for me it does not seem to. Maybe @colemickens can enlighten us :-)

Switching to this config fixed the problem for me:
```
	# https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/programs/sway.nix
	programs.sway = {
		enable = true;
		wrapperFeatures = {
			base = true;
			gtk = true;
		};
		extraSessionCommands = ''
			# SDL:
			export SDL_VIDEODRIVER=wayland
			# QT (needs qt5.qtwayland in systemPackages):
			export QT_QPA_PLATFORM=wayland-egl
			export QT_WAYLAND_DISABLE_WINDOWDECORATION="1"
			# Fix for some Java AWT applications (e.g. Android Studio),
			# use this if they aren't displayed properly:
			export _JAVA_AWT_WM_NONREPARENTING=1
		'';
		extraPackages = with pkgs; [ swaylock swayidle foot dmenu mako grim slurp ];
	};

	# minimal greetd: log in spec'd user automatically
	# https://nixos.wiki/wiki/Greetd
	services.greetd = {
		enable = true;
		settings = rec {
			initial_session = {
				command = "dbus-run-session sway";
				user = "mh";
			};
			default_session = initial_session;
		};
	};
```
