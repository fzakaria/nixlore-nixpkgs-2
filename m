From: "arcz" <arcz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sgx-sdk: init at 2.14
Date: Wed, 13 Oct 2021 18:08:32 +0000
Message-ID: <126990.rc728327403@nixpkgs.nixlore.dev>
In-Reply-To: <126990.rc727379648@nixpkgs.nixlore.dev>
References: <126990@nixpkgs.nixlore.dev> <126990.rc727379648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126990#discussion_r728327403
X-GitHub-Login: arcz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/sgxsdk/default.nix b/pkgs/os-specific/linux/sgxsdk/default.nix
> @@ -48,62 +50,111 @@ stdenv.mkDerivation {
> [...]
> +    nasm-cf = writeShellScript "nasm-cf"
> +                "${sgx-asm-pp} --MITIGATION-CVE-2020-0551=CF $@";
> +    ipp-crypto-cve_2020_0551_cf = callPackage (import ./ipp-crypto.nix) {
> +      extraCmakeFlags = [ "-DCMAKE_ASM_NASM_COMPILER=${nasm-cf}" ];
> +    };
> +
> +  in ''
> +    export ARCH=intel64

I think Linux SDK supports only x64 but this line turned out to be not needed anyway.
