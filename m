From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sgx-sdk: init at 2.14
Date: Tue, 12 Oct 2021 18:10:09 +0000
Message-ID: <126990.rc727379353@nixpkgs.nixlore.dev>
In-Reply-To: <126990@nixpkgs.nixlore.dev>
References: <126990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126990#discussion_r727379353
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/sgxsdk/default.nix b/pkgs/os-specific/linux/sgxsdk/default.nix
> @@ -48,62 +50,111 @@ stdenv.mkDerivation {
> [...]
> +  # patching the Makefile for reproducibility issues.
> +  buildPhase = let
> +    ipp-crypto-no_mitigation = callPackage (import ./ipp-crypto.nix) {};
> +
> +    sgx-asm-pp = "python ${src}/build-scripts/sgx-asm-pp.py --assembler=nasm";
> +
> +    nasm-load = writeShellScript "nasm-load"
> +                  "${sgx-asm-pp} --MITIGATION-CVE-2020-0551=LOAD $@";

```suggestion
    nasm-load = writeShellScript "nasm-load" "${sgx-asm-pp} --MITIGATION-CVE-2020-0551=LOAD $@";
```
