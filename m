From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kbst: 0.1.5 -> 0.2.1
Date: Fri, 30 Jun 2023 02:37:42 +0000
Message-ID: <240633.patch.a8e7b9684f1a@nixpkgs.nixlore.dev>
In-Reply-To: <240633@nixpkgs.nixlore.dev>
References: <240633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240633/commits/a8e7b9684f1ad62fc200eb0ce3ad11308cb91802
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/kbst/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/networking/cluster/kbst/default.nix b/pkgs/applications/networking/cluster/kbst/default.nix
index 9a949bc8c800..30207b07457f 100644
--- a/pkgs/applications/networking/cluster/kbst/default.nix
+++ b/pkgs/applications/networking/cluster/kbst/default.nix
@@ -2,15 +2,17 @@
 
 buildGoModule rec {
   pname = "kbst";
-  version = "0.1.5";
+  version = "0.2.1";
 
   src = fetchFromGitHub{
     owner = "kbst";
     repo = "kbst";
     rev = "v${version}";
-    sha256 = "0cz327fl6cqj9rdi8zw6xrazzigjymhn1hsbjr9xxvfvfnn67xz2";
+    hash = "sha256-tbSYNJp/gzEz+wEAe3bvIiZL5axZvW+bxqTOBkYSpMY=";
   };
 
+  vendorHash = "sha256-+FY6KGX606CfTVKM1HeHxCm9PkaqfnT5XeOEXUX3Q5I=";
+
   ldflags =
     let package_url = "github.com/kbst/kbst"; in
     [
@@ -22,8 +24,6 @@ buildGoModule rec {
       "-X ${package_url}.gitTreeState=clean"
     ];
 
-  vendorSha256 = "sha256-DZ47Bj8aFfBnxU9+e1jZiTMF75rCJtcj4yUfZRJWCic=";
-
   doCheck = false;
 
   doPostInstallCheck = true;
