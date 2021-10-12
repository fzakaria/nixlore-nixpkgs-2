From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sgx-sdk: init at 2.14
Date: Tue, 12 Oct 2021 18:10:19 +0000
Message-ID: <126990.rc727379483@nixpkgs.nixlore.dev>
In-Reply-To: <126990@nixpkgs.nixlore.dev>
References: <126990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126990#discussion_r727379483
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/sgxsdk/default.nix b/pkgs/os-specific/linux/sgxsdk/default.nix
> @@ -48,62 +50,111 @@ stdenv.mkDerivation {
> [...]
> +    nasm-load = writeShellScript "nasm-load"
> +                  "${sgx-asm-pp} --MITIGATION-CVE-2020-0551=LOAD $@";
> +    ipp-crypto-cve_2020_0551_load = callPackage (import ./ipp-crypto.nix) {
> +      extraCmakeFlags = [ "-DCMAKE_ASM_NASM_COMPILER=${nasm-load}" ];
> +    };
> +
> +    nasm-cf = writeShellScript "nasm-cf"
> +                "${sgx-asm-pp} --MITIGATION-CVE-2020-0551=CF $@";

```suggestion
    nasm-cf = writeShellScript "nasm-cf" "${sgx-asm-pp} --MITIGATION-CVE-2020-0551=CF $@";
```
