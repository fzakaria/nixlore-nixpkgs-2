From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/plasma5: add a few extra things by default
Date: Sat, 04 Jun 2022 17:54:37 +0000
Message-ID: <175738.rc889599479@nixpkgs.nixlore.dev>
In-Reply-To: <175738.rc889041312@nixpkgs.nixlore.dev>
References: <175738@nixpkgs.nixlore.dev> <175738.rc889041312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175738#discussion_r889599479
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/plasma5.nix b/nixos/modules/services/x11/desktop-managers/plasma5.nix
> @@ -344,6 +344,7 @@ in
>  
>            qtvirtualkeyboard
>  
> +          qt5.qttools

The problem of wrapping it is that, in the case of `joystickwake`, that `qdbus` is needed only on Plasma Wayland. It's not necessary on Gnome, for instance, so the combo Gnome+joystickwake will install an unneeded dependency, and it's impossible to install this dependency only if the user is using Plasma (unless `joystickwake` is turned into an option). There are probably other script that assume "The user is using Plasma => `qdbus` is in PATH". For example... [the tips page](https://userbase.kde.org/Plasma/Tips) (8 matches) or [the "useful commands" collection](https://userbase.kde.org/KDE_Connect/Tutorials/Useful_commands) (9 matches) from the official KDE userbase wiki.
Finally, `qttols` is already installed with Plasma (it's for example a dependency of `spectacle`). With this, it's just exposed in the PATH (maybe I should add a comment for that).

Still, you have the final say.
