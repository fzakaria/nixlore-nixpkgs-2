From: "Felix Maurer" <felix@felix-maurer.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] doc: Document disabling cargo phases in Rust builds
Date: Thu, 03 Aug 2023 21:51:30 +0000
Message-ID: <247035.patch.73b2384eb52f@nixpkgs.nixlore.dev>
In-Reply-To: <247035@nixpkgs.nixlore.dev>
References: <247035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247035/commits/73b2384eb52f607b41d4d8c3b15b5a1bd190e28f
X-GitHub-Login: skyfmmf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since 042adf08d1c ("cargo/hooks: allow hooks to be disabled"), it is possible
to disable the default cargo hooks. This allows to switch back to the default
phases from stdenv. This can be useful to package projects that rely on
Makefiles.
---
 doc/languages-frameworks/rust.section.md | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/doc/languages-frameworks/rust.section.md b/doc/languages-frameworks/rust.section.md
index 08738026447a..0cd8c56baed5 100644
--- a/doc/languages-frameworks/rust.section.md
+++ b/doc/languages-frameworks/rust.section.md
@@ -397,9 +397,13 @@ In this scenario, the `checkPhase` will be ran in `debug` mode as well.
 
 Some packages may use custom scripts for building/installing, e.g. with a `Makefile`.
 In these cases, it's recommended to override the `buildPhase`/`installPhase`/`checkPhase`.
-
 Otherwise, some steps may fail because of the modified directory structure of `target/`.
 
+If you want to run targets from a `Makefile`, instead of overriding the phases,
+you can set `dontCargoBuild`/`dontCargoInstall`/`dontCargoCheck` to `true` to
+use the [default phases from `stdenv`](#sec-stdenv-phases), which execute make
+targets and can be controlled by various variables in the derivation.
+
 ### Building a crate with an absent or out-of-date Cargo.lock file {#building-a-crate-with-an-absent-or-out-of-date-cargo.lock-file}
 
 `buildRustPackage` needs a `Cargo.lock` file to get all dependencies in the
