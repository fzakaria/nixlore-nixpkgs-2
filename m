From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgsMusl.cargo: fix build
Date: Thu, 27 Oct 2022 19:19:14 +0000
Message-ID: <190796.c1293960856@nixpkgs.nixlore.dev>
In-Reply-To: <190796@nixpkgs.nixlore.dev>
References: <190796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190796#issuecomment-1293960856
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New version:

- Changes the Cargo fix to apply to the build platform rather than the host platform. (Verified experimentally with https://github.com/NixOS/nixpkgs/pull/196333) that this is correct.
- Adds the much-requested comments.
- Applies the rustc fix only for dynamically-linked musl targets, to avoid unexpectedly changing upstream behaviour in other circumstances.
- (Re)sets the linker in the Cargo config override, which fixes cross-compiling _from_ musl.

Builds I have tested (from x86_64) (with https://github.com/NixOS/nixpkgs/pull/196333 merged in):

- [x] pkgsMusl.fd
- [x] pkgsMusl.cargo
- [x] pkgsStatic.fd
- [ ] ~pkgsMusl.pkgsStatic.fd~ <ins>`pkgsMusl.pkgsStatic.buildPackages.rustc` fails to build, I think because it's trying to statically link proc macros.  So maybe we will have to do something about the crt-static default for the build platform after all…</ins>
- [x] cargo
- [x] fd
- [x] pkgsCross.musl64.cargo
- [x] pkgsCross.musl64.fd
- [x] pkgsCross.aarch64-multiplatform.cargo
- [x] pkgsCross.aarch64-multiplatform.fd
- [x] pkgsMusl.pkgsCross.aarch64-multiplatform.cargo
- [x] pkgsMusl.pkgsCross.aarch64-multiplatform.fd
- [x] pkgsMusl.pkgsCross.aarch64-multiplatform.pkgsStatic.fd

~Nothing has failed yet.  I'm just waiting for the remainder of the builds.~
