From: "Lyle Mantooth" <lyle@menteeth.us>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] erlang: cross compile support
Date: Tue, 21 Mar 2023 18:32:33 +0000
Message-ID: <222407.patch.ff178bb18f21@nixpkgs.nixlore.dev>
In-Reply-To: <222407@nixpkgs.nixlore.dev>
References: <222407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222407/commits/ff178bb18f215cee032f27f22236103ced3df898
X-GitHub-Login: IslandUsurper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In order for Erlang to be cross-compiled, it requires a
native-architecture version of Erlang to be in the PATH.
`pkgsBuildBuild.beam_minimal.interperters.erlang` is added to
`depsBuildBuild`.

An attempt to evaluate correctly.
---
 .../manual/release-notes/rl-2605.section.md   |  2 ++
 .../interpreters/erlang/generic-builder.nix   | 24 +++++++++++++++----
 2 files changed, 22 insertions(+), 4 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2605.section.md b/nixos/doc/manual/release-notes/rl-2605.section.md
index f89d9d3942bf..2aed693317e2 100644
--- a/nixos/doc/manual/release-notes/rl-2605.section.md
+++ b/nixos/doc/manual/release-notes/rl-2605.section.md
@@ -192,6 +192,8 @@ See <https://github.com/NixOS/nixpkgs/issues/481673>.
   `component.settings`. The unix module now supports using SSH keys from Kanidm via
   `services.kanidm.unix.sshIntegration = true`.
 
+- `beam.interpreters.erlang` may now be cross-compiled using the derivations under `pkgsCross`. This also includes all derivations under `beam.packages` and `beam_minimal`.
+
 - `glibc` has been updated to version 2.42.
 
   This version no longer makes the stack executable when a shared library requires this. A symptom
diff --git a/pkgs/development/interpreters/erlang/generic-builder.nix b/pkgs/development/interpreters/erlang/generic-builder.nix
index 5d6b0f3eb699..8168818d4ed5 100644
--- a/pkgs/development/interpreters/erlang/generic-builder.nix
+++ b/pkgs/development/interpreters/erlang/generic-builder.nix
@@ -35,6 +35,7 @@
   openjdk11,
   openssl,
   perl,
+  pkgsBuildBuild,
   runtimeShell,
   stdenv,
   systemd,
@@ -50,6 +51,7 @@ let
     optionals
     optionalString
     ;
+  erlBuilder = pkgsBuildBuild.beam_minimal.interpreters."erlang_${lib.versions.major version}";
 
   wxPackages2 =
     if stdenv.hostPlatform.isDarwin then
@@ -75,6 +77,7 @@ let
     gawk
     gnused
   ];
+  isCross = stdenv.hostPlatform != stdenv.buildPlatform;
 in
 stdenv.mkDerivation {
   pname = "erlang" + optionalString javacSupport "_javac" + optionalString odbcSupport "_odbc";
@@ -92,6 +95,7 @@ stdenv.mkDerivation {
     DOC_TARGETS = "man chunks";
     LANG = "C.UTF-8";
   };
+  strictDeps = true;
 
   nativeBuildInputs = [
     makeWrapper
@@ -111,10 +115,21 @@ stdenv.mkDerivation {
   ++ optionals javacSupport [ openjdk11 ]
   ++ optionals enableSystemd [ systemd ];
 
+  depsBuildBuild = [
+    perl
+    libxslt
+  ]
+  ++ optionals isCross [ erlBuilder ];
+
   # disksup requires a shell
-  postPatch = ''
-    substituteInPlace lib/os_mon/src/disksup.erl --replace-fail '"sh ' '"${runtimeShell} '
-  '';
+  postPatch =
+    optionalString isCross ''
+      substituteInPlace erts/emulator/Makefile.in \
+        --replace-fail '`utils/find_cross_ycf`' '${pkgsBuildBuild.beam_minimal.interpreters.erlang}/lib/erlang/erts-*/bin/yielding_c_fun'
+    ''
+    + optionalString (lib.versionOlder "25" version) ''
+      substituteInPlace lib/os_mon/src/disksup.erl --replace-fail '"sh ' '"${runtimeShell} '
+    '';
 
   debugInfo = enableDebugInfo;
 
@@ -135,7 +150,8 @@ stdenv.mkDerivation {
   ++ optional enableSystemd "--enable-systemd"
   ++ optional stdenv.hostPlatform.isDarwin "--enable-darwin-64bit"
   # make[3]: *** [yecc.beam] Segmentation fault: 11
-  ++ optional (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) "--disable-jit";
+  ++ optional (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) "--disable-jit"
+  ++ optionals isCross [ "erl_xcomp_sysroot=${stdenv.cc.libc}" ];
 
   installTargets = [
     "install"
