From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] trivial-builders: replace writeReferencesToFile with writeClosure
Date: Wed, 29 Nov 2023 22:35:30 +0000
Message-ID: <178717.rc1409944697@nixpkgs.nixlore.dev>
In-Reply-To: <178717.rc1408403319@nixpkgs.nixlore.dev>
References: <178717@nixpkgs.nixlore.dev> <178717.rc1408403319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178717#discussion_r1409944697
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders/test/invoke-writeMultipleReferencesToFile.nix b/pkgs/build-support/trivial-builders/test/invoke-writeMultipleReferencesToFile.nix
> @@ -0,0 +1,6 @@
> +{ lib ? import ../../../../lib
> +, pkgs ? import ../../../.. { config = { }; overlays = { }; }
> +}:

Uh-huh. So

1. The motivation for calling the file directly as opposed to through `test.trivial-builders.references` is to be able to run the `.sh` script outside the VM
2. Tests outside the VM do not work yet

RE: 1. Can't we just passthru the `invoke*` derivation in the `nixosTest`? Then we could access it by the attribute path

RE: 2. Let's just merge the part that is usable right now, and carry over the less clean bits into the later PRs?
