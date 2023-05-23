From: =?utf-8?q?Stanis=C5=82aw_Pitucha?= <git@viraptor.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libsForQt5.liblastfm: fix intel darwin build
Date: Tue, 23 May 2023 23:33:03 +0000
Message-ID: <233698.patch.87fbf6d79acb@nixpkgs.nixlore.dev>
In-Reply-To: <233698@nixpkgs.nixlore.dev>
References: <233698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233698/commits/87fbf6d79acb3f990ce60438a2bf290640474c39
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/qt5-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/qt5-packages.nix b/pkgs/top-level/qt5-packages.nix
index 6de840951521..742bb4a482ae 100644
--- a/pkgs/top-level/qt5-packages.nix
+++ b/pkgs/top-level/qt5-packages.nix
@@ -124,7 +124,9 @@ in (kdeFrameworks // plasmaMobileGear // plasma5 // plasma5.thirdParty // kdeGea
 
   libdbusmenu = callPackage ../development/libraries/libdbusmenu-qt/qt-5.5.nix { };
 
-  liblastfm = callPackage ../development/libraries/liblastfm { };
+  liblastfm = pkgs.darwin.apple_sdk_11_0.callPackage ../development/libraries/liblastfm {
+    inherit (libsForQt5) qtbase;
+  };
 
   libopenshot = callPackage ../applications/video/openshot-qt/libopenshot.nix { };
 
