From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] trivial-builders: replace writeReferencesToFile with writeClosure
Date: Wed, 29 Nov 2023 19:36:41 +0000
Message-ID: <178717.rc1409780047@nixpkgs.nixlore.dev>
In-Reply-To: <178717.rc1408403319@nixpkgs.nixlore.dev>
References: <178717@nixpkgs.nixlore.dev> <178717.rc1408403319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178717#discussion_r1409780047
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders/test/invoke-writeMultipleReferencesToFile.nix b/pkgs/build-support/trivial-builders/test/invoke-writeMultipleReferencesToFile.nix
> @@ -0,0 +1,6 @@
> +{ lib ? import ../../../../lib
> +, pkgs ? import ../../../.. { config = { }; overlays = { }; }
> +}:

> AFAIU I'm getting an unexpected extra line:
> 
> ```
> vm-test-run-nixpkgs-trivial-builders> machine: output: --- /dev/fd/63   2023-11-29 13:38:10.831614073 +0000
> vm-test-run-nixpkgs-trivial-builders> +++ /dev/fd/62    2023-11-29 13:38:10.831614073 +0000
> vm-test-run-nixpkgs-trivial-builders> @@ -14,3 +14,4 @@
> vm-test-run-nixpkgs-trivial-builders>  /nix/store/qn3ggz5sf3hkjs2c797xf7nan3amdxmp-glibc-2.38-27
> vm-test-run-nixpkgs-trivial-builders>  /nix/store/s2f1sqfsdi4pmh23nfnrh42v17zsvi5y-libunistring-1.1
> vm-test-run-nixpkgs-trivial-builders>  /nix/store/sbldylj3clbkc0aqvjjzfa6slp4zdvlj-hello-2.12.1
> vm-test-run-nixpkgs-trivial-builders> +/nix/store/wxiv7cbgpncmc87qadf14nnf9ip39749-invoke-writeReferencesToFile.nix
> ```

The line was missing in the file produced by `writeMultipleReferencesToFile`.

After hours of debugging, it turns out that `toString` doesn't always do string interpolation on string-interoperable stuff, especially when the input is a [path value](https://nixos.org/manual/nix/stable/language/values#type-path).

Changing the `toString` to `(path: "${path}")` that constructs the `pathListFile` fixes the problem.
