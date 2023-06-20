From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] emacs: add back support in wrapper for using passthru.nativeComp
Date: Tue, 20 Jun 2023 01:23:06 +0000
Message-ID: <238665.patch.a9facfae6c9d@nixpkgs.nixlore.dev>
In-Reply-To: <238665@nixpkgs.nixlore.dev>
References: <238665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238665/commits/a9facfae6c9d4e147e5d2a16d878e7cdb2fcb243
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The API was changed in https://github.com/NixOS/nixpkgs/pull/235859.

(cherry picked from commit 3ef5accbff272bb3b223ab89c21a9db69a43719d)
---
 pkgs/build-support/emacs/wrapper.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/emacs/wrapper.nix b/pkgs/build-support/emacs/wrapper.nix
index 4c30a0657122..5aaf04d8b312 100644
--- a/pkgs/build-support/emacs/wrapper.nix
+++ b/pkgs/build-support/emacs/wrapper.nix
@@ -36,7 +36,7 @@ in customEmacsPackages.withPackages (epkgs: [ epkgs.evil epkgs.magit ])
 self:
 let
   inherit (self) emacs;
-  withNativeCompilation = emacs.withNativeCompilation or false;
+  withNativeCompilation = emacs.withNativeCompilation or emacs.nativeComp or false;
   withTreeSitter = emacs.withTreeSitter or false;
 in
 packagesFun: # packages explicitly requested by the user
