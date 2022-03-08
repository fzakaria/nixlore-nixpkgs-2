From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yosys: 0.12+54 -> 0.15
Date: Tue, 08 Mar 2022 21:21:35 +0000
Message-ID: <160342.r903598586@nixpkgs.nixlore.dev>
In-Reply-To: <160342@nixpkgs.nixlore.dev>
References: <160342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160342#pullrequestreview-903598586
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 160342` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- acl2

  16 packages built:

- abc-verifier
- echidna
- glasgow (python39Packages.glasgow)
- mcy
- openroad
- python310Packages.amaranth
- python310Packages.amaranth-boards
- python310Packages.amaranth-soc
- python310Packages.glasgow
- python39Packages.amaranth
- python39Packages.amaranth-boards
- python39Packages.amaranth-soc
- symbiyosys
- yosys
- yosys-bluespec
- yosys-ghdl

---

`abc` can run.

Not sure if `acl2` failure was here before this PR. It fails with:
```session
builder for '/nix/store/867ldvc7p8v0lq6qm6qqr6mxf714046y-acl2-8.4.drv' failed with exit code 2; last 10 log lines:
  
  **CERTIFICATION FAILED** for /nix/store/189i2nyjy2w63jcnkal21paqr18v7sx2-acl2-8.4/share/acl2/books/models/y86/y86-basic/common/x86-state.lisp
  
  make: *** [/nix/store/189i2nyjy2w63jcnkal21paqr18v7sx2-acl2-8.4/share/acl2/books/build/make_cert:116: models/y86/y86-basic/common/x86-state.cert] Error 1
  make: *** Waiting for unfinished jobs....
  Built /nix/store/189i2nyjy2w63jcnkal21paqr18v7sx2-acl2-8.4/share/acl2/books/rtl/rel9/support/support/oddr-proofs.cert (2.546s)
  Built /nix/store/189i2nyjy2w63jcnkal21paqr18v7sx2-acl2-8.4/share/acl2/books/projects/filesystems/absfat/abs-find-file.cert (879.519s)
  Built /nix/store/189i2nyjy2w63jcnkal21paqr18v7sx2-acl2-8.4/share/acl2/books/rtl/rel9/support/support/setbits-proofs.cert (26.784s)
  Built /nix/store/189i2nyjy2w63jcnkal21paqr18v7sx2-acl2-8.4/share/acl2/books/workshops/2011/krug-et-al/support/MinVisor/setup-nested-page-tables.cert (3730.064s)
  Built /nix/store/189i2nyjy2w63jcnkal21paqr18v7sx2-acl2-8.4/share/acl2/books/projects/filesystems/eqfat.cert (1128.408s)
```
