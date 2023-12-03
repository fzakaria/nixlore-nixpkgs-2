From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] trivial-builders: replace writeReferencesToFile with writeClosure
Date: Sun, 03 Dec 2023 08:27:06 +0000
Message-ID: <178717.rc1413025283@nixpkgs.nixlore.dev>
In-Reply-To: <178717.rc1412904115@nixpkgs.nixlore.dev>
References: <178717@nixpkgs.nixlore.dev> <178717.rc1412904115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178717#discussion_r1413025283
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders/test/invoke-writeReferencesToFile.nix b/pkgs/build-support/trivial-builders/test/invoke-writeReferencesToFile.nix
> @@ -1,4 +1,6 @@
> -{ pkgs ? import ../../../.. { config = {}; overlays = []; } }:
> +{ pkgs
> +, writeReferencesToFile ? pkgs.writeReferencesToFile
> +}:
>  pkgs.lib.mapAttrs
> -  (k: v: pkgs.writeReferencesToFile v)
> +  (k: v: writeReferencesToFile v)
>    (import ./sample.nix { inherit pkgs; })

The refactoring is provided in #204462. We don't even need the `invoke-` files to run the tests both directly and inside the build sandbox.

The diff would be large, and that's why I'm not planning to place it here.
