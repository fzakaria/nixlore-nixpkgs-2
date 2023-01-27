From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] [RFC 140 2b] `pkgs/by-name`: Automated migration
Date: Fri, 27 Jan 2023 14:05:28 +0000
Message-ID: <211832.rc1088998197@nixpkgs.nixlore.dev>
In-Reply-To: <211832.rc1088557066@nixpkgs.nixlore.dev>
References: <211832@nixpkgs.nixlore.dev> <211832.rc1088557066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211832#discussion_r1088998197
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

Yes indeed, two levels means that `pkgs/unit` has a bit less than 1000 subdirectories, and each of those also has less than 1000 subdirectories with the current package distribution.
