From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] osquery: re-init at 5.5.1
Date: Tue, 11 Jul 2023 17:20:07 +0000
Message-ID: <201562.rc1260039599@nixpkgs.nixlore.dev>
In-Reply-To: <201562.rc1055009846@nixpkgs.nixlore.dev>
References: <201562@nixpkgs.nixlore.dev> <201562.rc1055009846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201562#discussion_r1260039599
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/osquery/default.nix b/pkgs/tools/system/osquery/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +      # https://github.com/osquery/osquery/blob/877d5e69ab97e15800b5c5128b3de2cf6f322942/libraries/cmake/formula/openssl/CMakeLists.txt#L3-L4.
> +      version = "1.1.1q";
> +      sha256 = "d7939ce614029cdff0b6c20f0e2e5703158a489a72b2507b8bd51bf8c8fd10ca";
> +    in
> +    fetchurl {
> +      inherit sha256;
> +      url = "https://www.openssl.org/source/openssl-${version}.tar.gz";
> +    };

I suceeded build osquery by using our openssl source.

However it fails when i try to build an archive with `srcOnly`:
```
opensslArchive =  runCommand "${openssl_1_1.name}-patched.tar.gz" { nativeBuildInputs = [gnutar]; } ''
    tar --transform='s|^./|${openssl_1_1.name}/|' -C ${srcOnly openssl_1_1} -czf $out .;
  '';
```
Below is the compile error.
```
**********************************************************************
***                                                                ***
***   OpenSSL has been successfully configured                     ***
***                                                                ***
***   If you encounter a problem while building, please open an    ***
***   issue on GitHub <https://github.com/openssl/openssl/issues>  ***
***   and include the output from the following command:           ***
***                                                                ***
***       perl configdata.pm --dump                                ***
***                                                                ***
***   (If you are new to OpenSSL, you might want to consult the    ***
***   'Troubleshooting' section in the INSTALL file first)         ***
***                                                                ***
**********************************************************************
[  1%] Built target thirdparty_bzip2
[  1%] Building C object libs/src/zlib/CMakeFiles/thirdparty_zlib.dir/src/inftrees.c.o
[  2%] Performing build step for 'openssl'
[  2%] Building C object libs/src/lzma/CMakeFiles/thirdparty_lzma.dir/src/src/liblzma/common/block_util.c.o
[  2%] Building C object libs/src/libaudit/CMakeFiles/thirdparty_libaudit.dir/src/lib/strsplit.c.o
/nix/store/51sszqz1d9kpx480scb1vllc00kxlx79-bash-5.2-p15/bin/bash: line 1: include/crypto/bn_conf.h: Permission denied
make[3]: *** [Makefile:667: include/crypto/bn_conf.h] Error 1
make[2]: *** [openssl/CMakeFiles/openssl.dir/build.make:87: openssl/openssl-prefix/src/openssl-stamp/openssl-build] Error 2
make[1]: *** [CMakeFiles/Makefile2:5432: openssl/CMakeFiles/openssl.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
```
