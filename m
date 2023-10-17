From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `qtct` is generally poorly supported by NixOS/HM
Date: Tue, 17 Oct 2023 12:42:52 +0000
Message-ID: <260696.c1766342094@nixpkgs.nixlore.dev>
In-Reply-To: <260696@nixpkgs.nixlore.dev>
References: <260696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260696#issuecomment-1766342094
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, the Qt integration in both NixOS and Home-Manager is a mess right now. They are similar but doesn't support the same feature set (for example, the Home-Manager one allows for setting `qt.platformTheme = "qt5ct` and `qt.style.name = "kvantum"`, that is recommended by Kvantum itself, however the NixOS modules does not because setting both is an assertion error).

Would be great if we could sync those two modules and get them to feature parity. CC @romildo since he maintains the NixOS module (I am the maintainer of the Home-Manager one).

> There is currently a https://github.com/NixOS/nixpkgs/issues/239909 preventing qt6ct from accessing the Kvantum style.

See this comment for a workaround: https://github.com/NixOS/nixpkgs/issues/239909#issuecomment-1766317147. Yes, setting the module for both Home-Manager and NixOS is ugly, but it works right now.

> When using the HM module, forcing variables QT_QPA_PLATFORMTHEME and QT_STYLE_OVERRIDE via env in the Hyprland configuration (equivalent to a wrapper script) file fixes the use of the theme for applications launched by it.

I think this is sadly expected. If you're launching any Wayland based Window Manager from anything else other than from shell (e.g.: `greetd` or a display manager), the Window Manager will not have access to the variables inside the user profile. I ended up just sourcing all environment variables from Home-Manager like this: https://github.com/thiagokokada/nix-configs/blob/194da66d00d543b2319527dd8edddad4557ed8c9/home-manager/desktop/sway/default.nix#L101-L102.

Using the NixOS module works as expected because this happens at system level (from `/etc/profile`), but of course Home-Manager has no permissions to touch those files and needs some "hacks" to set the user environment variables. While this mostly works as expected if you're starting a shell anyway, if you don't you're in your own.
