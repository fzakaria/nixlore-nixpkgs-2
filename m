From: "Patrick Hilhorst" <git@hilhorst.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] cbqn: allow override bootstrap process
Date: Wed, 25 Aug 2021 12:08:59 +0000
Message-ID: <135665.patch.d251060627db@nixpkgs.nixlore.dev>
In-Reply-To: <135665@nixpkgs.nixlore.dev>
References: <135665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135665/commits/d251060627db1416e9584cd2ad176e236267957d
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/interpreters/cbqn/default.nix | 21 +++++++++++++------
 1 file changed, 15 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/interpreters/cbqn/default.nix b/pkgs/development/interpreters/cbqn/default.nix
index 0f6e859fe9ed..f4a8a22499c3 100644
--- a/pkgs/development/interpreters/cbqn/default.nix
+++ b/pkgs/development/interpreters/cbqn/default.nix
@@ -1,4 +1,17 @@
-{ stdenv, lib, fetchFromGitHub, bootstrapped ? true, ripgrep }:
+let
+  # Allow the entire bootstrap sequence to be overridden
+  # if bootstrap == null, we just use the given bytecode and call it a day.
+  usingBytecode = generic: generic {
+    useBytecode = true;
+    testSuitePasses = false;
+  };
+  bootstrapProcess = generic: let
+    phase1 = usingBytecode generic;
+    phase2 = generic { bqn = phase1; };
+    phase3 = generic { bqn = phase2; };
+  in phase3;
+in
+{ stdenv, lib, fetchFromGitHub, bootstrap ? bootstrapProcess, ripgrep }:
 
 let
   libBQN = fetchFromGitHub {
@@ -69,9 +82,5 @@ let
         homepage = "https://mlochbaum.github.io/BQN/";
       };
     };
-
-  phase1 = generic { useBytecode = true; testSuitePasses = false; };
-  phase2 = generic { bqn = phase1; };
-  phase3 = generic { bqn = phase2; };
 in
-  if bootstrapped then phase3 else phase1
+  if bootstrap != null then bootstrap generic else usingBytecode generic
