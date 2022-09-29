From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 048/100] curlie: fix build on darwin
Date: Thu, 29 Sep 2022 05:40:53 +0000
Message-ID: <193458.patch.091016de0b63@nixpkgs.nixlore.dev>
In-Reply-To: <193458@nixpkgs.nixlore.dev>
References: <193458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193458/commits/091016de0b639107ecdecd714d8a56e5acc1abf7
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/networking/curlie/bump-golang-x-sys.patch | 13 +++++++++++++
 pkgs/tools/networking/curlie/default.nix            |  6 +++++-
 2 files changed, 18 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/tools/networking/curlie/bump-golang-x-sys.patch

diff --git a/pkgs/tools/networking/curlie/bump-golang-x-sys.patch b/pkgs/tools/networking/curlie/bump-golang-x-sys.patch
new file mode 100644
index 000000000000..100506413508
--- /dev/null
+++ b/pkgs/tools/networking/curlie/bump-golang-x-sys.patch
@@ -0,0 +1,13 @@
+diff --git a/go.mod b/go.mod
+index 660463a..5249458 100644
+--- a/go.mod
++++ b/go.mod
+@@ -2,7 +2,7 @@ module github.com/rs/curlie
+ 
+ require (
+ 	golang.org/x/crypto v0.0.0-20180524125353-159ae71589f3
+-	golang.org/x/sys v0.0.0-20191026070338-33540a1f6037
++	golang.org/x/sys v0.0.0-20211110154304-99a53858aa08
+ )
+ 
+ go 1.13
diff --git a/pkgs/tools/networking/curlie/default.nix b/pkgs/tools/networking/curlie/default.nix
index c251e1c149ee..e8e0980523b7 100644
--- a/pkgs/tools/networking/curlie/default.nix
+++ b/pkgs/tools/networking/curlie/default.nix
@@ -11,7 +11,11 @@ buildGoModule rec {
     hash = "sha256-3EKxuEpFm+lp2myMfymYYY9boSXGOF2iAdjtGKnjJK0=";
   };
 
-  vendorSha256 = "sha256-tYZtnD7RUurhl8yccXlTIvOxybBJITM+it1ollYJ1OI=";
+  patches = [
+    ./bump-golang-x-sys.patch
+  ];
+
+  vendorSha256 = "sha256-VsPdMUfS4UVem6uJgFISfFHQEKtIumDQktHQFPC1muc=";
 
   ldflags = [ "-s" "-w" "-X main.version=${version}" ];
 
