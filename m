From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] release-notes: explain libgcc changes
Date: Mon, 15 May 2023 08:06:32 +0000
Message-ID: <232000.patch.28e59ca16795@nixpkgs.nixlore.dev>
In-Reply-To: <232000@nixpkgs.nixlore.dev>
References: <232000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232000/commits/28e59ca1679510b0e1b6bf5ea4ce7ddeecdf911e
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit adds (quite a bit of) text to the release notes to try
to help out-of-tree Nix packages which are downstream of nixpkgs and
encounter breakage due to the libgcc changes.
---
 .../manual/release-notes/rl-2305.section.md   | 72 +++++++++++++++++++
 1 file changed, 72 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2305.section.md b/nixos/doc/manual/release-notes/rl-2305.section.md
index e0f18cca17a1..2ed6e315ec6c 100644
--- a/nixos/doc/manual/release-notes/rl-2305.section.md
+++ b/nixos/doc/manual/release-notes/rl-2305.section.md
@@ -524,6 +524,78 @@ In addition to numerous new and upgraded packages, this release has the followin
 
 ## Detailed migration information {#sec-release-23.05-migration}
 
+### libgcc is now packaged separately, may affect downstream packages
+
+Nixpkgs now puts `libgcc` in its own package, as most distributions
+do.  If you maintain a Nix expression outside of nixpkgs you may
+encounter link failures mentioning `-lgcc_s`, especially if you are
+using `autoPatchelf`.
+
+#### What do the link failures look like?
+
+It depends on what compiler and linker you're using.  Here are a few
+examples:
+
+```
+/nix/store/f4qnwzv6y0nq8lix33jr5ykkyybs6fxf-binutils-2.40/bin/ld: warning: libgcc_s.so.1, needed by ../x86_64-unknown-linux-gnu/libgo/.libs/libgo.so, not found (try using -rpath or -rpath-link)
+/nix/store/f4qnwzv6y0nq8lix33jr5ykkyybs6fxf-binutils-2.40/bin/ld: warning: libgcc_s.so.1, needed by ../x86_64-unknown-linux-gnu/libgo/.libs/libgo.so, not found (try using -rpath or -rpath-link)
+```
+
+```
+searching for dependencies of /nix/store/svym0wxqk6qp7dc7dxq3c5apw83jqqm6-cargo-1.70.0-nightly-2023-03-10-x86_64-unknown-linux-gnu/bin/cargo
+    libgcc_s.so.1 -> not found!
+```
+
+#### How can I fix the link failures?
+
+If you experience link failures like the one above, please try the
+following:
+
+1. (Preferred): add `(stdenv.cc.cc.libgcc or null)` to the
+   `buildInputs` of your expression.
+
+2. Add `(glibc.cc.libgcc or null)` to the `buildInputs` of your
+   expression.
+
+3. Change any use of `autoPatchelfHook` to
+   `autoPatchelfHookWithLibgcc`.
+
+#### Why was libgcc moved to its own package?
+
+Previously, nixpkgs copied `libgcc_s.so` out of the package which
+builds it (`gcc`) and into an unrelated package (`glibc`).  This
+copying caused serious [contamination problems](https://github.com/NixOS/nixpkgs/pull/170857#issuecomment-1170558348) which prevented
+`stdenv` from "bootstrapping past" ABI changes like [aarch64
+`-moutline-atomics`](https://github.com/NixOS/nixpkgs/issues/108111) and [powerpc64le IEEE-standard `long
+double`](https://github.com/NixOS/nixpkgs/pull/170215).  Moving `libgcc_s.so` into its own package was an
+essential part of a [larger project](https://github.com/NixOS/nixpkgs/pull/209870) to remove these kinds of
+artificial constraints on our bootstrap sequence.
+
+Complete technical details can be found in commit
+[7553d0fe29801938bcb280bb324b579ef9016aea](https://github.com/NixOS/nixpkgs/pull/209870/commits/7553d0fe29801938bcb280bb324b579ef9016aea).
+
+#### Why can't this be fixed automatically in nixpkgs?
+
+Glibc `dlopen()`s `libgcc_s` in order to implement [`pthread`
+cancellation](https://github.com/NixOS/nixpkgs/pull/210112#issuecomment-1379542735), by unwinding the stack.  Glibc also implements the
+dynamic linker on GNU/Linux systems like NixOS.  For reasons which
+remain somewhat vague, glibc has a [special and unique mechanism](https://sourceware.org/legacy-ml/libc-help/2013-11/msg00026.html)
+for loading `libgcc_s`, which is completely different from and more
+restrictive than the ordinary library-loading mechanism.
+
+Because `dlopen()` is used, *the fact that `libc.so` depends on
+`libgcc_s.so` is not expressed in the ELF file structure of any of
+these libraries*, nor is the dependency detectable by Nix's
+reference scanner.  Since this dependency is hidden so well from Nix
+and nixpkgs, our usual tooling (`autoPatchelf`, etc) cannot "see"
+this dependency.
+
+Some discussion of the tradeoffs involved in trying to auto-detect
+this can be found [here](https://github.com/NixOS/nixpkgs/issues/225963#issuecomment-1519381058).  At the moment all of the possible
+solutions are somewhat fragile.  Ideally glibc would expose this
+linkage dependency in its ELF file structure like all other
+libraries do.
+
 ### Pipewire configuration overrides {#sec-release-23.05-migration-pipewire}
 
 #### Why this change? {#sec-release-23.05-migration-pipewire-why}
