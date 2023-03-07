From: "realweezerfan93" <aidendscheller@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] use patch over main repo
Date: Tue, 07 Mar 2023 20:35:12 +0000
Message-ID: <220039.patch.bba4f1bab23a@nixpkgs.nixlore.dev>
In-Reply-To: <220039@nixpkgs.nixlore.dev>
References: <220039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220039/commits/bba4f1bab23af59bcb1e11a3cf375712cd5dfc75
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 17e26dfada328dc9c49611072ae2b7321fea0650)
---
 pkgs/tools/security/masscan/default.nix | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/security/masscan/default.nix b/pkgs/tools/security/masscan/default.nix
index 0afba8b55d63..1d7597bc8166 100644
--- a/pkgs/tools/security/masscan/default.nix
+++ b/pkgs/tools/security/masscan/default.nix
@@ -1,6 +1,7 @@
 { lib
 , stdenv
 , fetchFromGitHub
+, fetchpatch
 , installShellFiles
 , makeWrapper
 , libpcap
@@ -8,15 +9,24 @@
 
 stdenv.mkDerivation rec {
   pname = "masscan";
-  version = "144c527ed55275ee9fbb80bb14fbb5e3fcff3b7e";
+  version = "1.3.2";
 
   src = fetchFromGitHub {
     owner = "robertdavidgraham";
     repo = "masscan";
     rev = version;
-    sha256 = "sha256-pWrqldvdlPbA4dE9o+O8S+nhY1w7vVLkL95j9RFwAy0=";
+    sha256 = "sha256-mnGC/moQANloR5ODwRjzJzBa55OEZ9QU+9WpAHxQE/g=";
   };
 
+  patches = [
+    # Patches the missing "--resume" functionality 
+    (fetchpatch {
+      name = "resume.patch";
+      url = "https://github.com/robertdavidgraham/masscan/commit/90791550bbdfac8905917a109ed74024161f14b3.patch";
+      sha256 = "sha256-A7Fk3MBNxaad69MrUYg7fdMG77wba5iESDTIRigYslw=";
+    })
+  ];
+
   postPatch = lib.optionalString stdenv.isDarwin ''
     # Fix broken install command
     substituteInPlace Makefile --replace "-pm755" "-pDm755"
