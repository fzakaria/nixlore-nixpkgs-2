From: "Josh Hoffer" <jhoffer@sansorgan.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/15] Revert "meson: document the failed tests issue"
Date: Fri, 05 Nov 2021 18:49:56 +0000
Message-ID: <144779.patch.1af2393bd827@nixpkgs.nixlore.dev>
In-Reply-To: <144779@nixpkgs.nixlore.dev>
References: <144779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144779/commits/1af2393bd827d02b9910fa4c53d1de5a828e0408
X-GitHub-Login: Princemachiavelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 650c249d8f641c79623b80b0789feca42d2a30d5.
---
 .../tools/build-managers/meson/0.60/default.nix | 17 +++++------------
 1 file changed, 5 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/tools/build-managers/meson/0.60/default.nix b/pkgs/development/tools/build-managers/meson/0.60/default.nix
index a5efccfac9ca..b9e075fdb580 100644
--- a/pkgs/development/tools/build-managers/meson/0.60/default.nix
+++ b/pkgs/development/tools/build-managers/meson/0.60/default.nix
@@ -1,10 +1,8 @@
 { lib
-, fetchpatch
-, installShellFiles
-, ninja
-, pkg-config
 , python3
 , substituteAll
+, fetchpatch
+, installShellFiles
 }:
 
 python3.pkgs.buildPythonApplication rec {
@@ -61,14 +59,10 @@ python3.pkgs.buildPythonApplication rec {
 
   setupHook = ./setup-hook.sh;
 
-  # Meson included tests since 0.45, however they fail in Nixpkgs because they
-  # require a typical building environment (including C compiler and stuff).
-  # Just for the sake of documentation, the next lines are maintained here.
+  # 0.45 update enabled tests but they are failing
   doCheck = false;
-  checkInputs = [ ninja pkg-config ];
-  checkPhase = ''
-    python ./run_project_tests.py
-  '';
+  # checkInputs = [ ninja pkg-config ];
+  # checkPhase = "python ./run_project_tests.py";
 
   postFixup = ''
     pushd $out/bin
@@ -106,4 +100,3 @@ python3.pkgs.buildPythonApplication rec {
     inherit (python3.meta) platforms;
   };
 }
-# TODO: a more Nixpkgs-tailoired test suite
