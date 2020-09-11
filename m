From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python.pkgs.grpcio is broken in latest master
Date: Fri, 11 Sep 2020 22:24:49 +0000
Message-ID: <97811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97811
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
python.pkgs.grpcio is broken in latest master

**To Reproduce**
Steps to reproduce the behavior:
1. nix-build -A lieer

```
/build/source/third_party/boringssl-with-bazel/linux-x86_64/crypto/chacha/chacha-x86_64.S:56: undefined reference to `OPENSSL_ia32cap_P'
/nix/store/iygzjy14i075hkxr2gq8cpfjvk2rkx0b-binutils-2.31.1/bin/ld: python_build/temp.linux-x86_64-3.8/third_party/boringssl-with-bazel/linux-x86_64/crypto/chacha/chacha-x86_64.o: relocation R_X86_64_PC32 against undefined hidden symbol `OPENSSL_ia32cap_P' can not be used when making a shared object
/nix/store/iygzjy14i075hkxr2gq8cpfjvk2rkx0b-binutils-2.31.1/bin/ld: final link failed: bad value
collect2: error: ld returned 1 exit status
```

cc @matthewbauer @lopsided98 @jonringer https://github.com/NixOS/nixpkgs/pull/85246

---
GitHub: https://github.com/NixOS/nixpkgs/issues/97811
