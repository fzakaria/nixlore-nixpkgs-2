From: "jktjkt" <jktjkt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox fails to load cursors on Wayland
Date: Wed, 04 Oct 2023 15:15:23 +0000
Message-ID: <207339.c1747101887@nixpkgs.nixlore.dev>
In-Reply-To: <207339@nixpkgs.nixlore.dev>
References: <207339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207339#issuecomment-1747101887
X-GitHub-Login: jktjkt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm on Plasma-desktop with Wayland and fractional scaling. Some random Googling suggested running `dconf write /org/gnome/desktop/interface/cursor-theme "'Breeze_Snow'"`, but that did not help because the actual config writeout failed. Apparently, this needs a D-Bus service, and that one was not available:
```console-session
$ nix-shell -p dconf
$ dconf write /org/gnome/desktop/interface/cursor-theme "'Breeze_Snow'"
error: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name ca.desrt.dconf was not provided by any .service files
```

I had to set `programs.dconf.enable = true;` in my `/etc/nixos/configuration.nix`; once that has been done, plasma's `systemsettings` set a correct value for me, and the the already-running Firefox picked a correct icon theme dynamically. Now I (finally) see my mouse pointer in Firefox again, yay.
