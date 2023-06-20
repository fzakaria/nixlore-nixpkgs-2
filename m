From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] emacs: add back support in wrapper for using passthru.treeSitter
Date: Tue, 20 Jun 2023 01:23:07 +0000
Message-ID: <238665.patch.e19486f268a6@nixpkgs.nixlore.dev>
In-Reply-To: <238665@nixpkgs.nixlore.dev>
References: <238665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238665/commits/e19486f268a6107f2d0828c408a564830f307965
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The API was changed in https://github.com/NixOS/nixpkgs/pull/235859.

(cherry picked from commit 5f253d2521e371b7e5cb6ee72ba885ada985118b)
---
 pkgs/build-support/emacs/wrapper.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/emacs/wrapper.nix b/pkgs/build-support/emacs/wrapper.nix
index 5aaf04d8b312..a3842dec6997 100644
--- a/pkgs/build-support/emacs/wrapper.nix
+++ b/pkgs/build-support/emacs/wrapper.nix
@@ -37,7 +37,7 @@ self:
 let
   inherit (self) emacs;
   withNativeCompilation = emacs.withNativeCompilation or emacs.nativeComp or false;
-  withTreeSitter = emacs.withTreeSitter or false;
+  withTreeSitter = emacs.withTreeSitter or emacs.treeSitter or false;
 in
 packagesFun: # packages explicitly requested by the user
 let
