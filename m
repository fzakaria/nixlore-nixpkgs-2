From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] libsForQt5.mauiPackages.booth: depends on prison
Date: Thu, 31 Aug 2023 09:12:40 +0000
Message-ID: <252528.patch.ea9e8f83442c@nixpkgs.nixlore.dev>
In-Reply-To: <252528@nixpkgs.nixlore.dev>
References: <252528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252528/commits/ea9e8f83442cc83db3c44060b65dddf2ca841457
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise it fails to launch with

    qrc:/views/CameraPage.qml:15:1: module "org.kde.prison.scanner" is not installed
---
 pkgs/applications/maui/booth.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/maui/booth.nix b/pkgs/applications/maui/booth.nix
index 0f753832ad147..f820558958546 100644
--- a/pkgs/applications/maui/booth.nix
+++ b/pkgs/applications/maui/booth.nix
@@ -7,6 +7,7 @@
 , kirigami2
 , mauikit
 , mauikit-filebrowsing
+, prison
 , qtgraphicaleffects
 , qtmultimedia
 , qtquickcontrols2
@@ -27,6 +28,7 @@ mkDerivation {
     kirigami2
     mauikit
     mauikit-filebrowsing
+    prison
     qtgraphicaleffects
     qtmultimedia
     qtquickcontrols2
