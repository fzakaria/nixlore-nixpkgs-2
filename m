From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] trivial-builders: replace writeReferencesToFile with writeClosure
Date: Wed, 29 Nov 2023 04:14:13 +0000
Message-ID: <178717.rc1408716684@nixpkgs.nixlore.dev>
In-Reply-To: <178717.rc1408403319@nixpkgs.nixlore.dev>
References: <178717@nixpkgs.nixlore.dev> <178717.rc1408403319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178717#discussion_r1408716684
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders/test/invoke-writeMultipleReferencesToFile.nix b/pkgs/build-support/trivial-builders/test/invoke-writeMultipleReferencesToFile.nix
> @@ -0,0 +1,6 @@
> +{ lib ? import ../../../../lib
> +, pkgs ? import ../../../.. { config = { }; overlays = { }; }
> +}:

> H'm, I currently get this:
> 
> ```
> ❯ nix build github:ShamrockLee/nixpkgs/write-multiple-references#tests.trivial-builders.references
> ...
> 
>        error: getting status of '/nix/store/n1pz69ll149p06wf51k728rrwhz8aywr-source/pkgs/build-support/trivial-builders/test/samples': No such file or directory
> ```

Oops! It should be `sample.nix` instead of `samples`.
