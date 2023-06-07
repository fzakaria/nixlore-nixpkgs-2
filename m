From: "Diamondy4" <diamondy4@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libsForQt5.ark: rar handler alternative
Date: Wed, 07 Jun 2023 16:05:37 +0000
Message-ID: <236475.patch.0f0a33aa5d37@nixpkgs.nixlore.dev>
In-Reply-To: <236475@nixpkgs.nixlore.dev>
References: <236475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236475/commits/0f0a33aa5d37749ad0ce356011d04dd82e15cceb
X-GitHub-Login: Diamondy4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/kde/ark/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/kde/ark/default.nix b/pkgs/applications/kde/ark/default.nix
index b708cb1bd590..f6dd70682742 100644
--- a/pkgs/applications/kde/ark/default.nix
+++ b/pkgs/applications/kde/ark/default.nix
@@ -3,13 +3,13 @@
 , kiconthemes, kitemmodels, khtml, kio, kparts, kpty, kservice, kwidgetsaddons
 , libarchive, libzip
 # Archive tools
-, p7zip, lrzip
+, p7zip, lrzip, unar
 # Unfree tools
 , unfreeEnableUnrar ? false, unrar
 }:
 
 let
-  extraTools = [ p7zip lrzip ] ++ lib.optional unfreeEnableUnrar unrar;
+  extraTools = [ p7zip lrzip unar ] ++ lib.optional unfreeEnableUnrar unrar;
 in
 
 mkDerivation {
