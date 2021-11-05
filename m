From: "Jichao Ouyang" <oyanglulu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] synology-drive-client: fix editorconfig lint
Date: Fri, 05 Nov 2021 06:25:14 +0000
Message-ID: <144706.patch.83228039a079@nixpkgs.nixlore.dev>
In-Reply-To: <144706@nixpkgs.nixlore.dev>
References: <144706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144706/commits/83228039a079ccf7154d9ead96a7c9ab2337c8b3
X-GitHub-Login: jcouyang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/synology/drive.nix | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/networking/synology/drive.nix b/pkgs/applications/networking/synology/drive.nix
index 4ec5e1318253..06dbe00b81a6 100644
--- a/pkgs/applications/networking/synology/drive.nix
+++ b/pkgs/applications/networking/synology/drive.nix
@@ -4,7 +4,8 @@ let
   pname = "synology-drive-client";
   buildNumber = "12682";
   version = "3.0.2";
-  baseUrl = "https://global.download.synology.com/download/Utility/SynologyDriveClient";
+  baseUrl =
+    "https://global.download.synology.com/download/Utility/SynologyDriveClient";
   dmgImage =
     "${baseUrl}/${version}-${buildNumber}/Mac/Installer/synology-drive-client-${buildNumber}.dmg";
   debImage =
@@ -22,9 +23,9 @@ let
     inherit pname version;
 
     src = fetchurl {
-        url = debImage;
-        sha256 = "19fd2r39lb7bb6vkxfxyq0gp3l7pk5wy9fl0r7qwhym2jpi8yv6l";
-      };
+      url = debImage;
+      sha256 = "19fd2r39lb7bb6vkxfxyq0gp3l7pk5wy9fl0r7qwhym2jpi8yv6l";
+    };
 
     nativeBuildInputs = [ autoPatchelfHook dpkg ];
 
@@ -54,12 +55,13 @@ let
       cp -r $out/usr/bin $out/bin
       runHook postInstall
     '';
-    
+
     postInstall = ''
       substituteInPlace $out/bin/synology-drive \
-        --replace /opt/Synology/SynologyDrive $out/opt/Synology/SynologyDrive
+        --replace /opt/Synology/SynologyDrive $out/opt/Synology/SynologyDrive \
+        --replace /opt/apps/com.synology.drive/files/Synology/SynologyDrive $out/opt/Synology/SynologyDrive
     '';
-    
+
     dontWrapQtApps = true;
 
   };
