From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] git-sync: use postFixup instead of fixupPhase
Date: Thu, 12 Aug 2021 19:05:35 +0000
Message-ID: <133654.patch.ff0fa5554330@nixpkgs.nixlore.dev>
In-Reply-To: <133654@nixpkgs.nixlore.dev>
References: <133654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133654/commits/ff0fa5554330fe0b0c83b140342d5e80a2dbb52a
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d804b24b6be14c2d264b7381e32d02401fef3327)
---
 .../version-management/git-and-tools/git-sync/default.nix     | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/applications/version-management/git-and-tools/git-sync/default.nix b/pkgs/applications/version-management/git-and-tools/git-sync/default.nix
index 7683feb8cf46..68a5c9cd87bc 100644
--- a/pkgs/applications/version-management/git-and-tools/git-sync/default.nix
+++ b/pkgs/applications/version-management/git-and-tools/git-sync/default.nix
@@ -28,9 +28,7 @@ stdenv.mkDerivation rec {
     gnused
   ];
 
-  fixupPhase = ''
-    patchShebangs $out/bin
-
+  postFixup = ''
     wrap_path="${wrapperPath}":$out/bin
 
     wrapProgram $out/bin/git-sync \
