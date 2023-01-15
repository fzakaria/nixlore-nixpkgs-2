From: "Peng Guanwen" <pg999w@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Use buitins.currentSystem
Date: Sun, 15 Jan 2023 09:33:27 +0000
Message-ID: <210864.patch.ffe90311294a@nixpkgs.nixlore.dev>
In-Reply-To: <210864@nixpkgs.nixlore.dev>
References: <210864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210864/commits/ffe90311294ae0867e1fd64ee30bcf726d1a53f8
X-GitHub-Login: peng1999
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/nix/info/info.sh | 8 +-------
 1 file changed, 1 insertion(+), 7 deletions(-)

diff --git a/pkgs/tools/nix/info/info.sh b/pkgs/tools/nix/info/info.sh
index 64afac8f7553..6ec827350469 100755
--- a/pkgs/tools/nix/info/info.sh
+++ b/pkgs/tools/nix/info/info.sh
@@ -69,14 +69,8 @@ nixev() {
     nix-instantiate --eval --strict -E "$1"
 }
 
-# use `nix eval` command
-nixev2() {
-    nix eval --raw "$1"
-}
-
 desc_system() {
-    nixev '(import <nixpkgs> {}).stdenv.hostPlatform.system' 2>/dev/null ||
-        nixev2 'nixpkgs#stdenv.hostPlatform.system'
+    nixev 'builtins.currentSystem'
 }
 
 desc_host_os() {
