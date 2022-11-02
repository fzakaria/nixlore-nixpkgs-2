From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/50] curlie: drop patch in favor of hook
Date: Wed, 02 Nov 2022 22:48:33 +0000
Message-ID: <199243.patch.77943bf9a0f1@nixpkgs.nixlore.dev>
In-Reply-To: <199243@nixpkgs.nixlore.dev>
References: <199243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199243/commits/77943bf9a0f1fd54ededa41561b64a5a92d40454
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/networking/curlie/bump-golang-x-sys.patch | 13 -------------
 pkgs/tools/networking/curlie/default.nix            |  8 +++-----
 2 files changed, 3 insertions(+), 18 deletions(-)
 delete mode 100644 pkgs/tools/networking/curlie/bump-golang-x-sys.patch

diff --git a/pkgs/tools/networking/curlie/bump-golang-x-sys.patch b/pkgs/tools/networking/curlie/bump-golang-x-sys.patch
deleted file mode 100644
index 100506413508..000000000000
--- a/pkgs/tools/networking/curlie/bump-golang-x-sys.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/go.mod b/go.mod
-index 660463a..5249458 100644
---- a/go.mod
-+++ b/go.mod
-@@ -2,7 +2,7 @@ module github.com/rs/curlie
- 
- require (
- 	golang.org/x/crypto v0.0.0-20180524125353-159ae71589f3
--	golang.org/x/sys v0.0.0-20191026070338-33540a1f6037
-+	golang.org/x/sys v0.0.0-20211110154304-99a53858aa08
- )
- 
- go 1.13
diff --git a/pkgs/tools/networking/curlie/default.nix b/pkgs/tools/networking/curlie/default.nix
index e8e0980523b7..6af54e2796d7 100644
--- a/pkgs/tools/networking/curlie/default.nix
+++ b/pkgs/tools/networking/curlie/default.nix
@@ -1,4 +1,4 @@
-{ buildGoModule, fetchFromGitHub, lib, curlie, testers }:
+{ buildGoModule, fetchFromGitHub, lib, curlie, testers, updateGolangSysHook }:
 
 buildGoModule rec {
   pname = "curlie";
@@ -11,11 +11,9 @@ buildGoModule rec {
     hash = "sha256-3EKxuEpFm+lp2myMfymYYY9boSXGOF2iAdjtGKnjJK0=";
   };
 
-  patches = [
-    ./bump-golang-x-sys.patch
-  ];
+  nativeBuildInputs = [ updateGolangSysHook ];
 
-  vendorSha256 = "sha256-VsPdMUfS4UVem6uJgFISfFHQEKtIumDQktHQFPC1muc=";
+  vendorSha256 = "sha256-sumBuj0gI97gDM+kYsrpyzY2xpfUHUnJSgZtvwLXbAg=";
 
   ldflags = [ "-s" "-w" "-X main.version=${version}" ];
 
