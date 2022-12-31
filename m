From: "Seong Yong-ju" <sei40kr@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] whitesur-icon-theme: etc
Date: Sat, 31 Dec 2022 16:31:32 +0000
Message-ID: <208520.patch.e5c2ffab8915@nixpkgs.nixlore.dev>
In-Reply-To: <208520@nixpkgs.nixlore.dev>
References: <208520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208520/commits/e5c2ffab8915dac16086b8840346cc336a8979fe
X-GitHub-Login: sei40kr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add an option to use alternative icon set.
---
 pkgs/data/icons/whitesur-icon-theme/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/data/icons/whitesur-icon-theme/default.nix b/pkgs/data/icons/whitesur-icon-theme/default.nix
index 80f6b5ce24ae..d665c9f2b0d7 100644
--- a/pkgs/data/icons/whitesur-icon-theme/default.nix
+++ b/pkgs/data/icons/whitesur-icon-theme/default.nix
@@ -6,6 +6,7 @@
 , jdupes
 , boldPanelIcons ? false
 , blackPanelIcons ? false
+, alternativeIcons ? false
 , themeVariants ? []
 }:
 
@@ -54,6 +55,7 @@ stdenvNoCC.mkDerivation rec {
     ./install.sh --dest $out/share/icons \
       --name WhiteSur \
       --theme ${builtins.toString themeVariants} \
+      ${lib.optionalString alternativeIcons "--alternative"} \
       ${lib.optionalString boldPanelIcons "--bold"} \
       ${lib.optionalString blackPanelIcons "--black"}
 
