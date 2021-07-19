From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.graph-theory: init at 0.9
Date: Mon, 19 Jul 2021 13:17:19 +0000
Message-ID: <130624.c882539917@nixpkgs.nixlore.dev>
In-Reply-To: <130624@nixpkgs.nixlore.dev>
References: <130624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130624#issuecomment-882539917
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building when building with Coq 8.12

```
-bash-4.2$ nix log /nix/store/jp6svrgnxwig6xfc3bk8pl9l8jxji0w0-coq8.12-graph-theory-0.9.drv
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/v5i7w30168ih36gkp0zizclv0mpq5rhg-source
source root is source
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
no configure script, doing nothing
@nix { "action": "setPhase", "phase": "buildPhase" }
building
build flags: -j32 -l32 SHELL=/nix/store/x0dcb2rxlzf32g0ddfkqqz1sfcyx4yay-bash-4.4-p23/bin/bash
/nix/store/rpdv72w986k9nvj04xk827q9pnhvppjv-coq-8.12.2/bin/coq_makefile -f _CoqProject -o Makefile.coq
make[1]: Entering directory '/tmp/nix-build-coq8.12-graph-theory-0.9.drv-0/source'
COQDEP VFILES
COQC theories/edone.v
COQC theories/bounded.v
COQC theories/setoid_bigop.v
COQC theories/partition.v
COQC theories/preliminaries.v
File "./theories/partition.v", line 28, characters 0-23:
Error: The reference disjointWr was not found in the current environment.

make[2]: *** [Makefile.coq:716: theories/partition.vo] Error 1
make[2]: *** Waiting for unfinished jobs....
File "./theories/preliminaries.v", line 82, characters 0-80:
Error: The reference imset_f was not found in the current environment.

make[2]: *** [Makefile.coq:715: theories/preliminaries.vo] Error 1
make[1]: *** [Makefile.coq:339: all] Error 2
make[1]: Leaving directory '/tmp/nix-build-coq8.12-graph-theory-0.9.drv-0/source'
make: *** [Makefile:2: all] Error 2
```
