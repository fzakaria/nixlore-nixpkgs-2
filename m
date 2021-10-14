From: "Alex Winter" <git@alexwinter.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] Update pkgs/tools/cd-dvd/ventoy-bin/default.nix
Date: Thu, 14 Oct 2021 09:29:45 +0000
Message-ID: <141616.patch.e1a4b0969224@nixpkgs.nixlore.dev>
In-Reply-To: <141616@nixpkgs.nixlore.dev>
References: <141616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141616/commits/e1a4b09692241bfcfb5f1279665d5b4a6c2f27c7
X-GitHub-Login: lxwntr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/tools/cd-dvd/ventoy-bin/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/cd-dvd/ventoy-bin/default.nix b/pkgs/tools/cd-dvd/ventoy-bin/default.nix
index 6a2cdd79db0e..d0965c9349eb 100644
--- a/pkgs/tools/cd-dvd/ventoy-bin/default.nix
+++ b/pkgs/tools/cd-dvd/ventoy-bin/default.nix
@@ -22,10 +22,10 @@ in stdenv.mkDerivation rec {
   version = "1.0.54";
 
   nativeBuildInputs = [ autoPatchelfHook makeWrapper ]
-  ++ optional withQt5 qt5.wrapQtAppsHook;
+    ++ optional withQt5 qt5.wrapQtAppsHook;
   buildInputs = [ hexdump exfat dosfstools e2fsprogs xz util-linux bash parted ]
-  ++ optional withGtk3 gtk3
-  ++ optionals withQt5 [ qt5.qtbase ];
+    ++ optional withGtk3 gtk3
+    ++ optional withQt5 qt5.qtbase;
 
   src = fetchurl {
     url = "https://github.com/ventoy/Ventoy/releases/download/v${version}/ventoy-${version}-linux.tar.gz";
