From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sgx-sdk: init at 2.14
Date: Thu, 11 Nov 2021 17:04:32 +0000
Message-ID: <126990.rc747672915@nixpkgs.nixlore.dev>
In-Reply-To: <126990.patch.27ea8a9b82e1@nixpkgs.nixlore.dev>
References: <126990@nixpkgs.nixlore.dev> <126990.patch.27ea8a9b82e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126990#discussion_r747672915
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/sgx-sdk/default.nix b/pkgs/os-specific/linux/sgx-sdk/default.nix
> @@ -0,0 +1,159 @@
> [...]
> +
> +    nasm-load = writeShellScript "nasm-load" "${sgx-asm-pp} --MITIGATION-CVE-2020-0551=LOAD $@";
> +    ipp-crypto-cve_2020_0551_load = callPackage (import ./ipp-crypto.nix) {
> +      extraCmakeFlags = [ "-DCMAKE_ASM_NASM_COMPILER=${nasm-load}" ];
> +    };
> +
> +    nasm-cf = writeShellScript "nasm-cf" "${sgx-asm-pp} --MITIGATION-CVE-2020-0551=CF $@";
> +    ipp-crypto-cve_2020_0551_cf = callPackage (import ./ipp-crypto.nix) {

```suggestion
    ipp-crypto-cve_2020_0551_cf = callPackage ./ipp-crypto.nix {
```
