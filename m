From: "siryoussef" <53839210+siryoussef@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update default.nix
Date: Fri, 29 Sep 2023 05:16:44 +0000
Message-ID: <257969.patch.234d21e6a6f7@nixpkgs.nixlore.dev>
In-Reply-To: <257969@nixpkgs.nixlore.dev>
References: <257969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257969/commits/234d21e6a6f764d8e08e8748a48c65cbd1549133
X-GitHub-Login: siryoussef
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixing dependency error
---
 pkgs/development/python-modules/spyder/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/spyder/default.nix b/pkgs/development/python-modules/spyder/default.nix
index 9722222905a0..fe0c06e6836b 100644
--- a/pkgs/development/python-modules/spyder/default.nix
+++ b/pkgs/development/python-modules/spyder/default.nix
@@ -106,7 +106,9 @@ buildPythonPackage rec {
     sed -i /pyqtwebengine/d setup.py
     substituteInPlace setup.py \
       --replace "qdarkstyle>=3.0.2,<3.1.0" "qdarkstyle" \
-      --replace "ipython>=7.31.1,<8.0.0" "ipython"
+      --replace "ipython>=7.31.1,<9.0.0,!=8.8.0,!=8.9.0,!=8.10.0,!=8.11.0,!=8.12.0,!=8.12.1" "ipython" \
+      --replace "jedi>=0.17.2,<0.19.0" "jedi" \
+      --replace "pylsp >=1.7.4,<1.8.0" "pylsp"
   '';
 
   postInstall = ''
