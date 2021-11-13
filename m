From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-info: use `stdenv.hostPlatform.system`
Date: Sat, 13 Nov 2021 23:26:41 +0000
Message-ID: <145818.patch.0ecd6fc2fe01@nixpkgs.nixlore.dev>
In-Reply-To: <145818@nixpkgs.nixlore.dev>
References: <145818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145818/commits/0ecd6fc2fe013074af44ef1dbbe8c8f2b0eb0e6a
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pkgs.system` is an alias since 4246d6ce21d2d8d33e2d30f42b3d9d446c5dc143.
---
 pkgs/tools/nix/info/info.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/nix/info/info.sh b/pkgs/tools/nix/info/info.sh
index f108962b3bad..6708a541f3d9 100755
--- a/pkgs/tools/nix/info/info.sh
+++ b/pkgs/tools/nix/info/info.sh
@@ -70,7 +70,7 @@ nixev() {
 }
 
 desc_system() {
-    nixev '(import <nixpkgs> {}).system'
+    nixev '(import <nixpkgs> {}).stdenv.hostPlatform.system'
 }
 
 desc_host_os() {
