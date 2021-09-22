From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resholve: 0.5.1 -> 0.6.0, refactor, +binlore
Date: Wed, 22 Sep 2021 13:54:12 +0000
Message-ID: <138080.rc713967728@nixpkgs.nixlore.dev>
In-Reply-To: <138080.rc713910846@nixpkgs.nixlore.dev>
References: <138080@nixpkgs.nixlore.dev> <138080.rc713910846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138080#discussion_r713967728
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/resholve/default.nix b/pkgs/development/misc/resholve/default.nix
> @@ -1,9 +1,18 @@
> [...]
> +in
>  rec {
> -  resholve = callPackage ./resholve.nix { inherit doCheck; };
> -  resholvePackage =
> -    callPackage ./resholve-package.nix { inherit resholve; };
> +  resholve = callPackage ./resholve.nix {
> +    inherit (source) rSrc;
> +    inherit (source) version;

repeat: I've pushed https://github.com/abathur/resholve/commit/56983c00691a8d57705a992391d4faa1750c0870 combining multiple inherit messages. I'll include these changes with my next resholve PR.
