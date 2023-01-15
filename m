From: "Peng Guanwen" <pg999w@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nix-info: fix error when no channel installed
Date: Sun, 15 Jan 2023 09:33:26 +0000
Message-ID: <210864.patch.8bda2c3acce5@nixpkgs.nixlore.dev>
In-Reply-To: <210864@nixpkgs.nixlore.dev>
References: <210864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210864/commits/8bda2c3acce520c835e471b81912174402f7d554
X-GitHub-Login: peng1999
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The nix-info script fails when user only use flake.
This patch use the new nix CLI when old fails.
---
 pkgs/tools/nix/info/info.sh | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/nix/info/info.sh b/pkgs/tools/nix/info/info.sh
index c309e8be1649..64afac8f7553 100755
--- a/pkgs/tools/nix/info/info.sh
+++ b/pkgs/tools/nix/info/info.sh
@@ -69,8 +69,14 @@ nixev() {
     nix-instantiate --eval --strict -E "$1"
 }
 
+# use `nix eval` command
+nixev2() {
+    nix eval --raw "$1"
+}
+
 desc_system() {
-    nixev '(import <nixpkgs> {}).stdenv.hostPlatform.system'
+    nixev '(import <nixpkgs> {}).stdenv.hostPlatform.system' 2>/dev/null ||
+        nixev2 'nixpkgs#stdenv.hostPlatform.system'
 }
 
 desc_host_os() {
@@ -98,7 +104,7 @@ desc_multi_user() {
 }
 
 desc_nixpkgs_path() {
-    nixev '<nixpkgs>'
+    nixev '<nixpkgs>' 2>/dev/null || echo "not found"
 }
 
 channel_facts() {
