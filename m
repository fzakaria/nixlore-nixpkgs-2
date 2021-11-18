From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] kristal: add wrapQtAppsHook
Date: Thu, 18 Nov 2021 20:31:47 +0000
Message-ID: <146531.patch.8d904c69010c@nixpkgs.nixlore.dev>
In-Reply-To: <146531@nixpkgs.nixlore.dev>
References: <146531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146531/commits/8d904c69010c556b86531e23c0bf762f8c378bc3
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/browsers/kristall/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/browsers/kristall/default.nix b/pkgs/applications/networking/browsers/kristall/default.nix
index 9cf8c271b52c..c085f569a13c 100644
--- a/pkgs/applications/networking/browsers/kristall/default.nix
+++ b/pkgs/applications/networking/browsers/kristall/default.nix
@@ -15,7 +15,7 @@ stdenv.mkDerivation rec {
     sed -i '1i #include <errno.h>' src/browsertab.cpp
   '';
 
-  nativeBuildInputs = [ qmake ];
+  nativeBuildInputs = [ wrapQtAppsHook qmake ];
 
   buildInputs = [ qtmultimedia ];
 
