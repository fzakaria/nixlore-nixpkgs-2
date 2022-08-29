From: "yvesf" <yvesf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] sane-backends: fix cross-compilation
Date: Mon, 29 Aug 2022 20:50:09 +0000
Message-ID: <188859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188859
X-GitHub-Login: yvesf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #188858

###### Description of changes

Change sane-backends to succeed in cross compilation.

There are three issues addressed:
- the "sane-desc" tool used during the build-process is compiled for the build architecture too
- define HAVE_MMAP to not fail the pieusb backend compilation if under cross compilation
- only delete net.conf file if it exists. It does not exist if BACKENDS is overriden to skip all but a defined set of sane backends

###### Things done

- ✔️ nix build .#sane-backends native on x86_64-linux system
- ✔️ nix build .#pkgsCross.aarch64-multiplatform.sane-backends cross compile aarch64 on x86_64
- ✔️ manually tested custom application on rpi4 cross compiled on x86_64 that uses sane with genesys backend

---
GitHub: https://github.com/NixOS/nixpkgs/pull/188859
base-commit: 1f5e797dd095d0ce248657ffa3b3dcfd812b7285
