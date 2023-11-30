From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] trivial-builders: replace writeReferencesToFile with writeClosure
Date: Thu, 30 Nov 2023 14:01:45 +0000
Message-ID: <178717.rc1410717123@nixpkgs.nixlore.dev>
In-Reply-To: <178717.rc1408403319@nixpkgs.nixlore.dev>
References: <178717@nixpkgs.nixlore.dev> <178717.rc1408403319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178717#discussion_r1410717123
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders/test/invoke-writeMultipleReferencesToFile.nix b/pkgs/build-support/trivial-builders/test/invoke-writeMultipleReferencesToFile.nix
> @@ -0,0 +1,6 @@
> +{ lib ? import ../../../../lib
> +, pkgs ? import ../../../.. { config = { }; overlays = { }; }
> +}:

> RE: 1. Can't we just passthru the `invoke*` derivation in the `nixosTest`? Then we could access it by the attribute path

That's sounds reasonable. I implemented it in #204462, which becomes a great refactor of `tests.trivial-builders.references`. I'll try to add the tests here with minimal changes, and integrate the two PRs once any of them get merged.
