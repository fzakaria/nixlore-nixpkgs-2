From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] krankerl: init at 0.13.0
Date: Mon, 05 Apr 2021 10:42:56 +0000
Message-ID: <118582.patch.35c0dd291aed@nixpkgs.nixlore.dev>
In-Reply-To: <118582@nixpkgs.nixlore.dev>
References: <118582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118582/commits/35c0dd291aed0a502712135b46b3ac4a46b7e879
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/krankerl/default.nix | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/tools/krankerl/default.nix b/pkgs/development/tools/krankerl/default.nix
index 2b136b8cb062..b771fe6bfc5c 100644
--- a/pkgs/development/tools/krankerl/default.nix
+++ b/pkgs/development/tools/krankerl/default.nix
@@ -1,5 +1,5 @@
 { lib
-, fetchgit
+, fetchFromGitHub
 , rustPlatform
 , pkg-config
 , openssl
@@ -12,15 +12,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "krankerl";
-  version = "v0.13.0";
+  version = "0.13.0";
 
-  src = fetchgit {
-    url = "https://github.com/ChristophWurst/krankerl.git";
-    rev = version;
+  src = fetchFromGitHub {
+    owner = "ChristophWurst";
+    repo = "krankerl";
+    rev = "v${version}";
     sha256 = "1gp8b2m8kcz2f16zv9xwv4n1zki6imvz9z31kixh6amdj6fif3d1";
   };
 
-  cargoSha256 = "sha256:00b634w9kwbqjhyifnb3py2mdqghhf6j82q4k555fffidy1pnzxx";
+  cargoSha256 = "sha256:01hcxs14wwhhvr08x816wa3jcm4zvm6g7vais793cgijipyv00rc";
 
   nativeBuildInputs = [
     pkg-config
@@ -39,9 +40,9 @@ rustPlatform.buildRustPackage rec {
   ];
 
   meta = with lib; {
-    description = " A CLI helper to manage, package and publish Nextcloud apps ";
+    description = "A CLI helper to manage, package and publish Nextcloud apps";
     homepage = "https://github.com/ChristophWurst/krankerl";
-    license = licenses.gpl3;
+    license = licenses.gpl3Only;
     platforms = platforms.linux;
     maintainers = with maintainers; [ onny ];
   };
