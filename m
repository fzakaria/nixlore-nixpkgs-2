From: =?utf-8?q?Jos=C3=A9_Romildo?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] enlightenment.ephoto: add update script
Date: Thu, 27 Oct 2022 13:44:19 +0000
Message-ID: <198067.patch.5dea95dfeec8@nixpkgs.nixlore.dev>
In-Reply-To: <198067@nixpkgs.nixlore.dev>
References: <198067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198067/commits/5dea95dfeec82e9ea6ca75d0d6eb01e176e50235
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/enlightenment/ephoto/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/desktops/enlightenment/ephoto/default.nix b/pkgs/desktops/enlightenment/ephoto/default.nix
index 33c116872fe1..c7681bfe0e47 100644
--- a/pkgs/desktops/enlightenment/ephoto/default.nix
+++ b/pkgs/desktops/enlightenment/ephoto/default.nix
@@ -5,6 +5,7 @@
 , ninja
 , pkg-config
 , efl
+, directoryListingUpdater
 }:
 
 stdenv.mkDerivation rec {
@@ -26,6 +27,8 @@ stdenv.mkDerivation rec {
     efl
   ];
 
+  passthru.updateScript = directoryListingUpdater { };
+
   meta = with lib; {
     description = "Image viewer and editor written using the Enlightenment Foundation Libraries";
     homepage = "https://www.smhouston.us/ephoto/";
