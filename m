From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] prismlauncher: add unwrapped packages
Date: Fri, 19 May 2023 16:39:00 +0000
Message-ID: <229918.rc1199163245@nixpkgs.nixlore.dev>
In-Reply-To: <229918.patch.e17bf7b2723b@nixpkgs.nixlore.dev>
References: <229918@nixpkgs.nixlore.dev> <229918.patch.e17bf7b2723b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229918#discussion_r1199163245
X-GitHub-Login: SuperSandro2000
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

don't we need a dontWrapQtApps to not double wrap?
