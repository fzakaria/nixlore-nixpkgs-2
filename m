From: "Colin L Rice" <colin@daedrum.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vend: Use nix-community fork of vend.
Date: Sun, 02 Aug 2020 22:01:03 +0000
Message-ID: <94574.patch.34ae13430a8f@nixpkgs.nixlore.dev>
In-Reply-To: <94574@nixpkgs.nixlore.dev>
References: <94574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94574/commits/34ae13430a8f45c7e07c4b0311e97ae0d9cfada2
X-GitHub-Login: c00w
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that pkgs.govendor is currently taken by a package which is
orphaned by upstream. It's mildly confusing to have vend point to
nix-community/govendor, but I felt govendor was a better name for the
nix tool since it's easy to understand what's it's for, compared to vend
which won't really make sense to anyone who doesn't package go.
---
 pkgs/development/tools/vend/default.nix       | 14 ++++++--------
 pkgs/development/tools/vend/remove_tidy.patch | 13 -------------
 2 files changed, 6 insertions(+), 21 deletions(-)
 delete mode 100644 pkgs/development/tools/vend/remove_tidy.patch

diff --git a/pkgs/development/tools/vend/default.nix b/pkgs/development/tools/vend/default.nix
index 13aa8aeb6ad5..17de33b13de2 100644
--- a/pkgs/development/tools/vend/default.nix
+++ b/pkgs/development/tools/vend/default.nix
@@ -2,22 +2,20 @@
 
 buildGoModule {
   pname = "vend";
-  version = "unstable-2020-06-04";
-
-  patches = [./remove_tidy.patch];
+  version = "unstable-2020-08-02";
 
   # A permanent fork from master is maintained to avoid non deterministic go tidy
   src = fetchFromGitHub {
-    owner = "c00w";
-    repo = "vend";
-    rev = "24fdebfdb2c3cc0516321a9cf33a3fd81c209c04";
-    sha256 = "112p9dz9by2h2m3jha2bv1bvzn2a86bpg1wphgmf9gksjpwy835l";
+    owner = "nix-community";
+    repo = "govendor";
+    rev = "f01e881a2959c32f9ac3217c32518a856aaea92e";
+    sha256 = "1qwi8wjryv93lmcis5vv5bikghj8qs5j46jh9fkv4fxazv0lxrb0";
   };
 
   vendorSha256 = null;
 
   meta = with stdenv.lib; {
-    homepage = "https://github.com/c00w/vend";
+    homepage = "https://github.com/nix-community/govendor";
     description = "A utility which vendors go code including c dependencies";
     maintainers = with maintainers; [ c00w ];
     license = licenses.mit;
diff --git a/pkgs/development/tools/vend/remove_tidy.patch b/pkgs/development/tools/vend/remove_tidy.patch
deleted file mode 100644
index d5db74a1bd70..000000000000
--- a/pkgs/development/tools/vend/remove_tidy.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/cli/cmd.go b/cli/cmd.go
-index c766559..3a133fd 100644
---- a/cli/cmd.go
-+++ b/cli/cmd.go
-@@ -12,7 +12,7 @@ import (
- // UpdateModule makes sure the module is updated ready to vendor the
- // dependencies.
- func UpdateModule() {
--	var commands = []string{"tidy", "download", "vendor"}
-+	var commands = []string{"download", "vendor"}
- 
- 	for _, command := range commands {
- 		cmd := exec.Command("go", "mod", command)
