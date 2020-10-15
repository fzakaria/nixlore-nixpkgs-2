From: "Cole Mickens" <cole.mickens@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] vscodium: 1.51.1->1.52.0; fix for darwin-x64
Date: Thu, 15 Oct 2020 20:24:22 +0000
Message-ID: <100641.patch.a67e9422d9dd@nixpkgs.nixlore.dev>
In-Reply-To: <100641@nixpkgs.nixlore.dev>
References: <100641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100641/commits/a67e9422d9ddf9589fcd88f1c4fe7f3dcc6418dd
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/update-vscodium.sh |  4 ++--
 pkgs/applications/editors/vscode/vscodium.nix       | 10 +++++-----
 2 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/editors/vscode/update-vscodium.sh b/pkgs/applications/editors/vscode/update-vscodium.sh
index 974941e6cc3f..70ddfe43de9b 100755
--- a/pkgs/applications/editors/vscode/update-vscodium.sh
+++ b/pkgs/applications/editors/vscode/update-vscodium.sh
@@ -27,6 +27,6 @@ VSCODIUM_LINUX_AARCH64_URL="https://github.com/VSCodium/vscodium/releases/downlo
 VSCODIUM_LINUX_AARCH64_SHA256=$(nix-prefetch-url ${VSCODIUM_LINUX_AARCH64_URL})
 sed -i "s/aarch64-linux = \".\{52\}\"/aarch64-linux = \"${VSCODIUM_LINUX_AARCH64_SHA256}\"/" "$ROOT/vscodium.nix"
 
-VSCODIUM_DARWIN_URL="https://github.com/VSCodium/vscodium/releases/download/${VSCODIUM_VER}/VSCodium-darwin-${VSCODIUM_VER}.zip"
+VSCODIUM_DARWIN_URL="https://github.com/VSCodium/vscodium/releases/download/${VSCODIUM_VER}/VSCodium-darwin-x64-${VSCODIUM_VER}.zip"
 VSCODIUM_DARWIN_SHA256=$(nix-prefetch-url ${VSCODIUM_DARWIN_URL})
-sed -i "s/x86_64-darwin = \".\{52\}\"/x86_64-darwin = \"${VSCODIUM_DARWIN_SHA256}\"/" "$ROOT/vscodium.nix"
+sed -i "s/x86_64-darwin = \".\{52\}\"/x86_64-darwin = \"${VSCODIUM_DARWIN_SHA256}\"/" "$ROOT/vscodium.nix"
\ No newline at end of file
diff --git a/pkgs/applications/editors/vscode/vscodium.nix b/pkgs/applications/editors/vscode/vscodium.nix
index 5c628d1f7bc3..9320cf0b27d5 100644
--- a/pkgs/applications/editors/vscode/vscodium.nix
+++ b/pkgs/applications/editors/vscode/vscodium.nix
@@ -5,16 +5,16 @@ let
 
   plat = {
     x86_64-linux = "linux-x64";
+    x86_64-darwin = "darwin-x64";
     aarch64-linux = "linux-arm64";
-    x86_64-darwin = "darwin";
   }.${system};
 
   archive_fmt = if system == "x86_64-darwin" then "zip" else "tar.gz";
 
   sha256 = {
-    x86_64-linux = "0hn4pqmabz3qf3bbqnn1fz7fcgzdkp2lwr2yzgmx8hhh3cff8bnb";
-    x86_64-darwin = "1x3wx0d99ihyya0n89qclc3jlhh0m72hs8hj7l0h3z6zmh6q2vzv";
-    aarch64-linux = "1cdg49gcz41mabh9hfmv2dz2ixjslsizcx3hxzcaw75in60h7swy";
+    x86_64-linux = "1134y8wg8201f02jfzp6110cqdyy92ihiy3b323w26s0fy8zmq3v";
+    x86_64-darwin = "1c1m390rsz8azlbjdp7bgd4gjzs2fhq391l6kpwrz51iil68nsy8";
+    aarch64-linux = "0zdpbrqbi0nl9crsz24kas18zifgz30vvpla1i06i1629g8avsjz";
   }.${system};
 
   sourceRoot = {
@@ -30,7 +30,7 @@ in
 
     # Please backport all compatible updates to the stable release.
     # This is important for the extension ecosystem.
-    version = "1.51.1";
+    version = "1.52.0";
     pname = "vscodium";
 
     executableName = "codium";
