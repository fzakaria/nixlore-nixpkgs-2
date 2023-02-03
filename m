From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/tools/filesystems/wiimms-iso-tools/default.nix
Date: Fri, 03 Feb 2023 01:02:09 +0000
Message-ID: <214289.patch.c6b19dacee51@nixpkgs.nixlore.dev>
In-Reply-To: <214289@nixpkgs.nixlore.dev>
References: <214289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214289/commits/c6b19dacee512281919d214dbf9cdbe524597d8e
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
(cherry picked from commit 9e71ccc3b36b931af2a7406e4c607f51780e74d4)
---
 pkgs/tools/filesystems/wiimms-iso-tools/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/tools/filesystems/wiimms-iso-tools/default.nix b/pkgs/tools/filesystems/wiimms-iso-tools/default.nix
index 4886794c9760..4519ee9d42a6 100644
--- a/pkgs/tools/filesystems/wiimms-iso-tools/default.nix
+++ b/pkgs/tools/filesystems/wiimms-iso-tools/default.nix
@@ -25,9 +25,7 @@ stdenv.mkDerivation rec {
   ];
 
   postPatch = ''
-    patchShebangs setup.sh
-    patchShebangs gen-template.sh
-    patchShebangs gen-text-file.sh
+    patchShebangs setup.sh gen-template.sh gen-text-file.sh
     substituteInPlace setup.sh --replace gcc "$CC"
     substituteInPlace Makefile --replace gcc "$CC"
   '';
