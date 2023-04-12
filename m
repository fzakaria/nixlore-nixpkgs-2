From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chickenPackages: various fixes
Date: Wed, 12 Apr 2023 21:35:16 +0000
Message-ID: <225860.rc1164675750@nixpkgs.nixlore.dev>
In-Reply-To: <225860.rc1164667862@nixpkgs.nixlore.dev>
References: <225860@nixpkgs.nixlore.dev> <225860.rc1164667862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225860#discussion_r1164675750
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/chicken/5/overrides.nix b/pkgs/development/compilers/chicken/5/overrides.nix
> @@ -16,7 +16,11 @@ let
>      (addPkgConfig old) // (addToPropagatedBuildInputs pkg old);
>    broken = old: { meta = old.meta // { broken = true; }; };
>    brokenOnDarwin = old: { meta = old.meta // { broken = stdenv.isDarwin; }; };
> -in {
> +  addToCscOptions = opt: old: {
> +    CSC_OPTIONS = lib.concatStringsSep " " ([ old.CSC_OPTIONS or "" ] ++ lib.toList opt);

Ah it is already done: https://github.com/NixOS/nixpkgs/blob/b9612fb909c94d51eb3090e06ac7cbc4bda2304d/pkgs/development/compilers/chicken/5/eggDerivation.nix#L23
