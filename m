From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Support XDG-conformant paths for internal Nix files
Date: Mon, 22 Nov 2021 22:17:51 +0000
Message-ID: <146515.rc754676366@nixpkgs.nixlore.dev>
In-Reply-To: <146515.patch.fb9ee158db8e@nixpkgs.nixlore.dev>
References: <146515@nixpkgs.nixlore.dev> <146515.patch.fb9ee158db8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146515#discussion_r754676366
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/ulauncher/0001-Adjust-get_data_path-for-NixOS.patch b/pkgs/applications/misc/ulauncher/0001-Adjust-get_data_path-for-NixOS.patch
> @@ -7,7 +7,7 @@ We construct the ulauncher data path from xdg_data_dirs
>  and prevent it from being a nix store path or being xdg_data_home.
>  We do this to prevent /nix/store paths being hardcoded to shortcuts.json.
>  On NixOS this path will either be /run/current-system/sw/share/ulauncher
> -or $HOME/.nix-profile/share/ulauncher if the user used nix-env.
> +or $XDG_DATA_HOME/nix/profile/share/ulauncher if the user used nix-env.

```suggestion
or $XDG_STATE_HOME/nix/profile/share/ulauncher if the user used nix-env.
```
