From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] [RFC 140 2b] `pkgs/by-name`: Automated migration
Date: Sun, 22 Jan 2023 18:25:29 +0000
Message-ID: <211832.rc1083519343@nixpkgs.nixlore.dev>
In-Reply-To: <211832.rc1083511418@nixpkgs.nixlore.dev>
References: <211832@nixpkgs.nixlore.dev> <211832.rc1083511418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211832#discussion_r1083519343
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
> @@ -8,7 +8,15 @@
> [...]
>  
> -
> +let
> +  # Cache mapping from attributes to unit directories up here so it can get
> +  # reused every time this file is called
> +  unitDirs = builtins.foldl' (result: shard:
> +    result // builtins.mapAttrs (name: type:
> +      ../unit + "/${shard}/${name}/pkg-fun.nix"

See https://github.com/nixpkgs-architecture/simple-package-paths#alternate-pkg-funnix-filename, feel free to open issues in that repository for feedback :)
