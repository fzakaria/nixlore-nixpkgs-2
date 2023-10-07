From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graalvm-oracle: init at 21
Date: Sat, 07 Oct 2023 22:13:18 +0000
Message-ID: <259639.rc1349581186@nixpkgs.nixlore.dev>
In-Reply-To: <259639.patch.cd3fc528ac49@nixpkgs.nixlore.dev>
References: <259639@nixpkgs.nixlore.dev> <259639.patch.cd3fc528ac49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259639#discussion_r1349581186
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

We need to set the proper meta here, including the license (that is probably `unfree`).
