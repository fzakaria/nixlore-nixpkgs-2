From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimpager: supply runtimeShell to Makefile
Date: Wed, 22 Sep 2021 18:32:18 +0000
Message-ID: <138985.patch.fda25f88d238@nixpkgs.nixlore.dev>
In-Reply-To: <138985@nixpkgs.nixlore.dev>
References: <138985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138985/commits/fda25f88d238899ecdc2b195e00855db24b761b7
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cross-compiles will otherwise detect an incorrect shell.
---
 pkgs/tools/misc/vimpager/build.nix  |  1 +
 pkgs/tools/misc/vimpager/latest.nix | 11 +++++++----
 2 files changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/misc/vimpager/build.nix b/pkgs/tools/misc/vimpager/build.nix
index a610a461656c..c77f623c5dcd 100644
--- a/pkgs/tools/misc/vimpager/build.nix
+++ b/pkgs/tools/misc/vimpager/build.nix
@@ -2,6 +2,7 @@
 , fetchFromGitHub
 , coreutils
 , sharutils
+, runtimeShell
 , version
 , sha256
 }:
diff --git a/pkgs/tools/misc/vimpager/latest.nix b/pkgs/tools/misc/vimpager/latest.nix
index c98b9a000147..4ea8d5be57fd 100644
--- a/pkgs/tools/misc/vimpager/latest.nix
+++ b/pkgs/tools/misc/vimpager/latest.nix
@@ -1,7 +1,10 @@
-{ callPackage }:
+{ callPackage, runtimeShell }:
 
-callPackage ./build.nix {
+(callPackage ./build.nix {
   version = "a4da4dfac44d1bbc6986c5c76fea45a60ebdd8e5";
   sha256  = "0gcjpw2q263hh8w2sjvq3f3k2d28qpkkv0jnl8hw1l7v604i8zxg";
-}
-
+}).overrideAttrs (old: {
+  postPatch = old.postPatch or "" + ''
+    echo 'echo ${runtimeShell}' > scripts/find_shell
+  '';
+})
