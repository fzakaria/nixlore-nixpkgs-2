From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Setuptools rust hook for cross compilation
Date: Sun, 30 Jul 2023 12:37:20 +0000
Message-ID: <212795.c1657129193@nixpkgs.nixlore.dev>
In-Reply-To: <212795@nixpkgs.nixlore.dev>
References: <212795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212795#issuecomment-1657129193
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this supposed to have fixed cross compiling cryptography (https://github.com/NixOS/nixpkgs/issues/205807)?
I have just tried building `pkgsCross.aarch64-multiplatform.python3.pkgs.cryptography` and `pkgsCross.raspberryPi.python3.pkgs.cryptography` and both fails with:
```
    cargo:warning=In file included from /nix/store/2c7sgx69p6mmp76cvmi5j6c72dj76jj8-python3-3.10.12/include/python3.10/Python.h:50,
    cargo:warning=                 from /build/cryptography-41.0.2/src/rust/target/arm-unknown-linux-gnueabihf/release/build/cryptography-cffi-6fefc26573e7d979/out/_openssl.c:57:
    cargo:warning=/nix/store/2c7sgx69p6mmp76cvmi5j6c72dj76jj8-python3-3.10.12/include/python3.10/pyport.h:746:2: error: #error "LONG_BIT definition appears wrong for platform (bad gcc/glibc config?)."
    cargo:warning=  746 | #error "LONG_BIT definition appears wrong for platform (bad gcc/glibc config?)."
    cargo:warning=      |  ^~~~~
    exit status: 1
```
