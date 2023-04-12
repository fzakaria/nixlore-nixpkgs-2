From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chickenPackages: various fixes
Date: Wed, 12 Apr 2023 21:39:17 +0000
Message-ID: <225860.rc1164678476@nixpkgs.nixlore.dev>
In-Reply-To: <225860.rc1164667862@nixpkgs.nixlore.dev>
References: <225860@nixpkgs.nixlore.dev> <225860.rc1164667862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225860#discussion_r1164678476
X-GitHub-Login: wegank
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

Yeah, but I guess `cscOptions` isn't really useful / overridable in `overrideAttrs`?
