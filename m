From: "Daniel Nagy" <danielnagy@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/27] chickenEggs.sha2: init at 4.0.5
Date: Sun, 20 Mar 2022 22:31:17 +0000
Message-ID: <165023.patch.876def9433d8@nixpkgs.nixlore.dev>
In-Reply-To: <165023@nixpkgs.nixlore.dev>
References: <165023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165023/commits/876def9433d8ee01d0675f71bb5c38623b25a37a
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/chicken/5/eggs.nix | 14 ++++++++++++++
 pkgs/development/compilers/chicken/5/eggs.scm |  1 +
 2 files changed, 15 insertions(+)

diff --git a/pkgs/development/compilers/chicken/5/eggs.nix b/pkgs/development/compilers/chicken/5/eggs.nix
index abbcbcfb64ae..8763941e3ff3 100644
--- a/pkgs/development/compilers/chicken/5/eggs.nix
+++ b/pkgs/development/compilers/chicken/5/eggs.nix
@@ -241,6 +241,20 @@ rec {
     ];
   };
 
+  sha2 = eggDerivation {
+    name = "sha2-4.0.5";
+
+    src = fetchegg {
+      name = "sha2";
+      version = "4.0.5";
+      sha256 = "020yc41gkpg2s48v5n1nnq02dii340yly2y1zsi71bbfbkai2vcs";
+    };
+
+    buildInputs = [
+      message-digest-primitive
+    ];
+  };
+
   spiffy = eggDerivation {
     name = "spiffy-6.3";
 
diff --git a/pkgs/development/compilers/chicken/5/eggs.scm b/pkgs/development/compilers/chicken/5/eggs.scm
index 807edc303446..fc2db3770a86 100644
--- a/pkgs/development/compilers/chicken/5/eggs.scm
+++ b/pkgs/development/compilers/chicken/5/eggs.scm
@@ -4,6 +4,7 @@ matchable
 apropos
 spiffy
 json
+sha2
 
 ;; other eggs to include in nixpkgs
 srfi-189
