From: "Slin Lee" <slin@slinlee.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vhs: add test for vhs
Date: Fri, 10 Mar 2023 18:37:33 +0000
Message-ID: <220528.patch.06f7235440f9@nixpkgs.nixlore.dev>
In-Reply-To: <220528@nixpkgs.nixlore.dev>
References: <220528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220528/commits/06f7235440f9b36c46eff91cb8c2d56dfa71d47f
X-GitHub-Login: slinlee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/vhs/darwin.nix |  6 +++++-
 pkgs/applications/misc/vhs/linux.nix  |  6 +++++-
 pkgs/applications/misc/vhs/test.nix   | 17 +++++++++++++++++
 3 files changed, 27 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/applications/misc/vhs/test.nix

diff --git a/pkgs/applications/misc/vhs/darwin.nix b/pkgs/applications/misc/vhs/darwin.nix
index f850d4178140..cca82c7de074 100644
--- a/pkgs/applications/misc/vhs/darwin.nix
+++ b/pkgs/applications/misc/vhs/darwin.nix
@@ -1,4 +1,4 @@
-{ lib, buildGoModule, installShellFiles, fetchFromGitHub, ffmpeg, ttyd, makeWrapper, pname, version, meta, src, vendorHash }:
+{ lib, buildGoModule, installShellFiles, fetchFromGitHub, ffmpeg, ttyd, makeWrapper, pname, version, meta, src, vendorHash, callPackage }:
 
 buildGoModule rec {
   inherit pname version meta src vendorHash;
@@ -16,4 +16,8 @@ buildGoModule rec {
       --fish <($out/bin/vhs completion fish) \
       --zsh <($out/bin/vhs completion zsh)
   '';
+
+  passthru.Tests = {
+    simple-execution = callPackage ./test.nix { };
+  };
 }
diff --git a/pkgs/applications/misc/vhs/linux.nix b/pkgs/applications/misc/vhs/linux.nix
index ad03e66130b3..9a3350cbe140 100644
--- a/pkgs/applications/misc/vhs/linux.nix
+++ b/pkgs/applications/misc/vhs/linux.nix
@@ -1,4 +1,4 @@
-{ lib, buildGoModule, installShellFiles, fetchFromGitHub, ffmpeg, ttyd, chromium, makeWrapper, pname, version, meta, src, vendorHash }:
+{ lib, buildGoModule, installShellFiles, fetchFromGitHub, ffmpeg, ttyd, chromium, makeWrapper, pname, version, meta, src, vendorHash, callPackage }:
 
 buildGoModule rec {
   inherit pname version meta src vendorHash;
@@ -17,4 +17,8 @@ buildGoModule rec {
       --zsh <($out/bin/vhs completion zsh)
   '';
 
+  passthru.Tests = {
+    simple-execution = callPackage ./test.nix { };
+  };
+
 }
diff --git a/pkgs/applications/misc/vhs/test.nix b/pkgs/applications/misc/vhs/test.nix
new file mode 100644
index 000000000000..31bdb9c271b9
--- /dev/null
+++ b/pkgs/applications/misc/vhs/test.nix
@@ -0,0 +1,17 @@
+{ runCommand, vhs }:
+
+let
+  inherit (vhs) pname version;
+in
+
+runCommand "${pname}-tests" { meta.timeout = 60; }
+  ''
+    if [[ `${vhs}/bin/vhs -v` != *"${version}"* ]]; then
+      echo "Error: program version does not match package version"
+      exit 1
+    fi
+    ${vhs}/bin/vhs new demo.tape
+    ${vhs}/bin/vhs < demo.tape | grep "Welcome to VHS!"
+    touch $out
+  ''
+
