From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] prismlauncher: add unwrapped packages
Date: Sat, 20 May 2023 08:01:22 +0000
Message-ID: <229918.rc1199576960@nixpkgs.nixlore.dev>
In-Reply-To: <229918.rc1199163245@nixpkgs.nixlore.dev>
References: <229918@nixpkgs.nixlore.dev> <229918.rc1199163245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229918#discussion_r1199576960
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/prismlauncher/wrapper.nix b/pkgs/games/prismlauncher/wrapper.nix
> @@ -0,0 +1,75 @@
> [...]
> +  buildInputs = [
> +    qtbase
> +    qtsvg
> +  ]
> +  ++ lib.optional (lib.versionAtLeast qtbase.version "6") qtwayland;
> +
> +  postBuild = ''
> +    wrapQtAppsHook

Oh, the reason why we do this in `postBuild` is that `symlinkJoin` doesn't (seem?) to have a `fixup` stage, so if we don't do this the wrapper will never run.

Additionally, the hook can only be called once either way.

https://github.com/NixOS/nixpkgs/blob/68c1807f3c523788b5ce58879ec67ed9c43022d6/pkgs/development/libraries/qt-6/hooks/wrap-qt-apps-hook.sh#L73-L75
