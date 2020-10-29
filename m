From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/6]_ocamlPackages.base64:_3.2.0_=E2=86=92_3.4.0?=
Date: Thu, 29 Oct 2020 10:15:53 +0000
Message-ID: <101995.c718592479@nixpkgs.nixlore.dev>
In-Reply-To: <101995@nixpkgs.nixlore.dev>
References: <101995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101995#issuecomment-718592479
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 101995` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- dune-release

  5 packages built:

- jackline
- libbap
- python27Packages.bap
- python37Packages.bap
- python38Packages.bap

dune-release fails cause the sandbox on Darwin is incomplete and it fails to bind to a socket.
```
builder for '/nix/store/35wa4ax1k5bcb7w96bqvv3iyxc0x6p8i-ocaml4.10.0-curly-unstable-2019-11-14.drv' failed with exit code 1; last 10 log lines:                                               ld: warning: building for macOS, but linking in object file (/nix/store/87fglmq38kx7f005y2hlpxyf1yrwvkn0-ocaml4.10.0-x509-0.11.2/lib/ocaml/4.10.0/site-lib/x509/x509.a(x509__Validation.o)) built for free standing                                                                                                                                                                     ld: warning: building for macOS, but linking in object file (/nix/store/87fglmq38kx7f005y2hlpxyf1yrwvkn0-ocaml4.10.0-x509-0.11.2/lib/ocaml/4.10.0/site-lib/x509/x509.a(x509.o)) built for free standing
  ld: warning: building for macOS, but linking in object file (/nix/store/a4wz30jdw70sqmgwddpwdkhxgbhgkffh-ocaml4.10.0-tls-0.12.5/lib/ocaml/4.10.0/site-lib/tls/lwt/tls_lwt.a(x509_lwt.o)) built for free standing
  ld: warning: building for macOS, but linking in object file (/nix/store/l99lgllrq9xqyi5bmdvfxk1c6bhnd6fl-ocaml4.10.0-zarith-1.10/lib/ocaml/4.10.0/site-lib/zarith/zarith.a(z.o)) built for free standing
    test_curly alias test/runtest (exit 2)
  (cd _build/default/test && ./test_curly.exe)
  Fatal error: exception Unix.Unix_error(Unix.EPERM, "bind", "")
  Testing curly.
  This run has ID `9F44F8A7-4CCA-4228-9E0A-F92013E0243C`.
  Done: 31/33 (jobs: 1)
cannot build derivation '/nix/store/6kai2h1s8f0bnf742dlpli9sdrnqzrwm-ocaml4.10.0-dune-release-1.4.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/sa34bi15136p7n33wmag4j3k0wj375cx-env.drv': 1 dependencies couldn't be built
```
