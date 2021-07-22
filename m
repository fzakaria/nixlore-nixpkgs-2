From: "sbellem" <sbellem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sgx-sdk: init at 2.14
Date: Thu, 22 Jul 2021 06:46:54 +0000
Message-ID: <126990.rc674539081@nixpkgs.nixlore.dev>
In-Reply-To: <126990.rc673849365@nixpkgs.nixlore.dev>
References: <126990@nixpkgs.nixlore.dev> <126990.rc673849365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126990#discussion_r674539081
X-GitHub-Login: sbellem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/sgxsdk/default.nix b/pkgs/os-specific/linux/sgxsdk/default.nix
> @@ -0,0 +1,109 @@
> [...]
> +
> +    cd external/ippcp_internal/
> +    make
> +    make clean
> +    make MITIGATION-CVE-2020-0551=LOAD
> +    make clean
> +    make MITIGATION-CVE-2020-0551=CF
> +    cd ../..

I am leaning towards building the ipp-crypto library in a separate derivation, such as in 0de316415d627c908c744279d6a5d7046840f4db.

Doing so somewhat reflects how Intel uses prebuilt binaries as dependencies. In other words, it would be similar to building the SGX SDK with Intel's prebuilt IPP Crypto as in https://github.com/sbellem/nix-sgx-sdk/blob/6360427aaa396d77843eb58e1db6d89884eba04a/sgxsdk-with-prebuilt-ipp.nix#L5-L8

```nix
  ipp_crypto = fetchurl {
    url = "https://download.01.org/intel-sgx/sgx-linux/2.13.3/optimized_libs_2.13.3.tar.gz";
    sha256 = "f46aceac799e546e5c01e484d7f7c01b34c1e1d79469600f86da2bd5b3ce7ad4";
  };
```
except that it would be built with the ipp-crypto from the nixpkgs as in https://github.com/sbellem/nix-linux-sgx/blob/sdk-with-nixpkg-ipp-dep/sdk.nix:

```nix
{ lib
# ...
, ippcrypto
}:
# ...
  preBuild = ''
    export BINUTILS_DIR=${binutils}/bin
    cp -r ${ippcrypto}/* ./external/ippcp_internal/
  '';
  buildFlags = [ "sdk_install_pkg" ];
# ...
```

/cc @arcz
