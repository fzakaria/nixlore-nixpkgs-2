From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graalvm-oracle: init at 21
Date: Sat, 07 Oct 2023 22:20:36 +0000
Message-ID: <259639.rc1349581744@nixpkgs.nixlore.dev>
In-Reply-To: <259639.rc1349581186@nixpkgs.nixlore.dev>
References: <259639@nixpkgs.nixlore.dev> <259639.rc1349581186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259639#discussion_r1349581744
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/graalvm/oracle/default.nix b/pkgs/development/compilers/graalvm/oracle/default.nix
> @@ -0,0 +1,12 @@
> [...]
> +, useMusl ? false
> +}:
> +
> +graalvmPackages.buildGraalvm {
> +  inherit useMusl;
> +  src = fetchurl (import ./hashes.nix).hashes.${stdenv.system};
> +  version = (import ./hashes.nix).version;
> +  meta.platforms = builtins.attrNames (import ./hashes.nix).hashes;

Free to use does not mean there are no restrictions. If you know that we can redistribute it with changes to the binaries, `unfreeRedistributabe` is fine and it will allow Hydra to cache it. But if you don't, the only option here is `unfree`, and in this case there is no cache.
