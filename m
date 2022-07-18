From: "aiotter" <git@aiotter.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] ble.sh: 0.3.3 -> 2022-07-21
Date: Mon, 18 Jul 2022 15:17:36 +0000
Message-ID: <181963.patch.d3e6b966deae@nixpkgs.nixlore.dev>
In-Reply-To: <181963@nixpkgs.nixlore.dev>
References: <181963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181963/commits/d3e6b966deae0167bd4080ccc0a78854d7be0210
X-GitHub-Login: aiotter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/bash/ble.sh/default.nix | 47 ++++++++++++++++-------------
 1 file changed, 26 insertions(+), 21 deletions(-)

diff --git a/pkgs/shells/bash/ble.sh/default.nix b/pkgs/shells/bash/ble.sh/default.nix
index 8d0c49fc78f6..1615bff28437 100644
--- a/pkgs/shells/bash/ble.sh/default.nix
+++ b/pkgs/shells/bash/ble.sh/default.nix
@@ -1,13 +1,14 @@
-{ lib, stdenvNoCC, fetchgit, git, curl, jq, nix-prefetch, runtimeShell }:
+{ lib, stdenvNoCC, fetchFromGitHub, git, curl, jq, nix-prefetch, bashInteractive, runtimeShell }:
 
-stdenvNoCC.mkDerivation {
+stdenvNoCC.mkDerivation rec {
   name = "ble.sh";
-  version = "0.3.3";
+  version = "2022-07-21";
 
-  src = fetchgit {
-    url = "https://github.com/akinomyoga/ble.sh.git";
-    rev = "refs/tags/v0.3.3";
-    hash = "sha256-Gfo2S1t5Kdy+8TEDS4M5yhyRShvzQIljdE0MQK1CL+4=";
+  src = fetchFromGitHub {
+    owner = "akinomyoga";
+    repo = "ble.sh";
+    rev = "a45077599d5c48d946de6e9b3c4baaaae9fc2633";
+    hash = "sha256-YUfDr3wmv7UGAoDQJBuXve0R34cQua4OyooppYXJIlU=";
     fetchSubmodules = true;
     leaveDotGit = true;
   };
@@ -16,6 +17,7 @@ stdenvNoCC.mkDerivation {
   buildInputs = [ curl jq nix-prefetch ];
 
   doCheck = true;
+  checkInputs = [ bashInteractive ];
 
   installFlags = [ "INSDIR=$(out)/share" ];
   postInstall = ''
@@ -34,23 +36,26 @@ stdenvNoCC.mkDerivation {
 
     function ble/base/package:nix/update {
       local rev=\$(${curl}/bin/curl -sL 'https://api.github.com/repos/akinomyoga/ble.sh/branches/master' | ${jq}/bin/jq -r '.commit.sha')
+      [[ "\$rev" == "${src.rev}" ]] && return 6
+
+      # We use fetchgit here, because nix-prefetch's fetchFromGitHub is broken
       local hash="\$(${nix-prefetch}/bin/nix-prefetch fetchgit --url 'https://github.com/akinomyoga/ble.sh.git' --branchName master --rev \$rev --leaveDotGit --fetchSubmodules 2>/dev/null)"
 
-      cat <<-EOS >/dev/stderr
-    	You cannot update ble.sh automatically via Nix.
-    	The latest ble.sh from master branch can be installed by overriding nixpkgs like following.
+      cat <<STDERR >/dev/stderr
+    You cannot update ble.sh to the latest version with Nix.
+    The latest ble.sh from master branch can be installed by overriding nixpkgs like following.
 
-    	  pkgs.ble-sh.overrideAttrs (_: {
-    	    src = pkgs.fetchgit {
-    	      url = "https://github.com/akinomyoga/ble.sh.git";
-    	      rev = "\$rev";
-    	      hash = "\$hash";
-    	      fetchSubmodules = true;
-    	      leaveDotGit = true;
-    	    };
-    	    doCheck = false;
-    	  });
-    	EOS
+      pkgs.ble-sh.overrideAttrs (_: {
+        src = pkgs.fetchFromGitHub {
+          owner = "akinomyoga";
+          repo = "ble.sh";
+          rev = "\$rev";
+          hash = "\$hash";
+          fetchSubmodules = true;
+          leaveDotGit = true;
+        };
+      });
+    STDERR
       return 1
     }
     SCRIPT
