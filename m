From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] trivial-builders: replace writeReferencesToFile with writeClosure
Date: Sun, 03 Dec 2023 15:56:08 +0000
Message-ID: <178717.rc1413143302@nixpkgs.nixlore.dev>
In-Reply-To: <178717.rc1412904115@nixpkgs.nixlore.dev>
References: <178717@nixpkgs.nixlore.dev> <178717.rc1412904115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178717#discussion_r1413143302
X-GitHub-Login: SomeoneSerge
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

Sure, I'd be happy with merging this as it is now
