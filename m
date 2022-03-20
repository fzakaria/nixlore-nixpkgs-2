From: "Daniel Nagy" <danielnagy@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/27] chickenEggs.tcp6: init at 0.2.1
Date: Sun, 20 Mar 2022 22:31:22 +0000
Message-ID: <165023.patch.5912e391b5af@nixpkgs.nixlore.dev>
In-Reply-To: <165023@nixpkgs.nixlore.dev>
References: <165023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165023/commits/5912e391b5af902d687c0c29f991553ced8fa229
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/chicken/5/eggs.nix | 15 +++++++++++++++
 pkgs/development/compilers/chicken/5/eggs.scm |  1 +
 2 files changed, 16 insertions(+)

diff --git a/pkgs/development/compilers/chicken/5/eggs.nix b/pkgs/development/compilers/chicken/5/eggs.nix
index 39d6a4c8c049..83bfc1cbb718 100644
--- a/pkgs/development/compilers/chicken/5/eggs.nix
+++ b/pkgs/development/compilers/chicken/5/eggs.nix
@@ -482,6 +482,21 @@ rec {
     ];
   };
 
+  tcp6 = eggDerivation {
+    name = "tcp6-0.2.1";
+
+    src = fetchegg {
+      name = "tcp6";
+      version = "0.2.1";
+      sha256 = "14dynnjgac28f46v781hi6kam326q6rh57pf0pvl0chdva4hlf3q";
+    };
+
+    buildInputs = [
+      socket
+      srfi-1
+    ];
+  };
+
   uri-common = eggDerivation {
     name = "uri-common-2.0";
 
diff --git a/pkgs/development/compilers/chicken/5/eggs.scm b/pkgs/development/compilers/chicken/5/eggs.scm
index fc2db3770a86..6e3405b95ec9 100644
--- a/pkgs/development/compilers/chicken/5/eggs.scm
+++ b/pkgs/development/compilers/chicken/5/eggs.scm
@@ -4,6 +4,7 @@ matchable
 apropos
 spiffy
 json
+tcp6
 sha2
 
 ;; other eggs to include in nixpkgs
