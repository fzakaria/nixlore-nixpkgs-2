From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] qt5.qtwebkit: never build on Hydra
Date: Sat, 20 May 2023 14:22:48 +0000
Message-ID: <233028.patch.8285ce9883a7@nixpkgs.nixlore.dev>
In-Reply-To: <233028@nixpkgs.nixlore.dev>
References: <233028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233028/commits/8285ce9883a708b02544310bacc3524b350cb39f
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It has a high cost in build time and is a very dangerous package.
---
 pkgs/development/libraries/qt-5/modules/qtwebkit.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/qt-5/modules/qtwebkit.nix b/pkgs/development/libraries/qt-5/modules/qtwebkit.nix
index a70ebd3fb74f..895895f920ea 100644
--- a/pkgs/development/libraries/qt-5/modules/qtwebkit.nix
+++ b/pkgs/development/libraries/qt-5/modules/qtwebkit.nix
@@ -58,5 +58,6 @@ qtModule {
     knownVulnerabilities = [
       "QtWebkit upstream is unmaintained and receives no security updates, see https://blogs.gnome.org/mcatanzaro/2022/11/04/stop-using-qtwebkit/"
     ];
+    hydraPlatforms = [ ]; # The security risk is very high and the time to build is high.
   };
 }
