From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildGoModule: move setup-hook to gotools
Date: Wed, 27 Jul 2022 00:13:52 +0000
Message-ID: <183038.patch.20bf583e60ab@nixpkgs.nixlore.dev>
In-Reply-To: <183038@nixpkgs.nixlore.dev>
References: <183038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183038/commits/20bf583e60ab0662ece368663122488528ebb9eb
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the hook is for gotools, doesn't need to live with buildGoModule

- also remove duplicate buildGoPackage hook
---
 pkgs/development/go-modules/tools/setup-hook.sh  | 1 -
 pkgs/development/go-packages/tools/setup-hook.sh | 1 -
 pkgs/development/tools/gotools/default.nix       | 2 +-
 pkgs/development/tools/gotools/setup-hook.sh     | 1 +
 4 files changed, 2 insertions(+), 3 deletions(-)
 delete mode 100644 pkgs/development/go-modules/tools/setup-hook.sh
 delete mode 100644 pkgs/development/go-packages/tools/setup-hook.sh
 create mode 100644 pkgs/development/tools/gotools/setup-hook.sh

diff --git a/pkgs/development/go-modules/tools/setup-hook.sh b/pkgs/development/go-modules/tools/setup-hook.sh
deleted file mode 100644
index e354e50c35aa..000000000000
--- a/pkgs/development/go-modules/tools/setup-hook.sh
+++ /dev/null
@@ -1 +0,0 @@
-export GOTOOLDIR=@bin@/bin
diff --git a/pkgs/development/go-packages/tools/setup-hook.sh b/pkgs/development/go-packages/tools/setup-hook.sh
deleted file mode 100644
index e354e50c35aa..000000000000
--- a/pkgs/development/go-packages/tools/setup-hook.sh
+++ /dev/null
@@ -1 +0,0 @@
-export GOTOOLDIR=@bin@/bin
diff --git a/pkgs/development/tools/gotools/default.nix b/pkgs/development/tools/gotools/default.nix
index 9ea238233c36..eaa521f7a17a 100644
--- a/pkgs/development/tools/gotools/default.nix
+++ b/pkgs/development/tools/gotools/default.nix
@@ -43,7 +43,7 @@ buildGoModule rec {
   # Set GOTOOLDIR for derivations adding this to buildInputs
   postInstall = ''
     mkdir -p $out/nix-support
-    substitute ${../../go-modules/tools/setup-hook.sh} $out/nix-support/setup-hook \
+    substitute ${./setup-hook.sh} $out/nix-support/setup-hook \
       --subst-var-by bin $out
   '';
 
diff --git a/pkgs/development/tools/gotools/setup-hook.sh b/pkgs/development/tools/gotools/setup-hook.sh
new file mode 100644
index 000000000000..e354e50c35aa
--- /dev/null
+++ b/pkgs/development/tools/gotools/setup-hook.sh
@@ -0,0 +1 @@
+export GOTOOLDIR=@bin@/bin
