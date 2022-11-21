From: "Alois Wohlschlager" <alois1@gmx-topmail.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qt6.qtdeclarative: build qmlls
Date: Mon, 21 Nov 2022 18:16:57 +0000
Message-ID: <202223.patch.b639a8c6a6d0@nixpkgs.nixlore.dev>
In-Reply-To: <202223@nixpkgs.nixlore.dev>
References: <202223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202223/commits/b639a8c6a6d02c2694318c1e8841f83388ebc6c5
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In order for the QML language server (qmlls) to be compiled, Qt
Declarative needs to be compiled against Qt Language Server. Enable the
appropriate dependencies.
---
 pkgs/development/libraries/qt-6/modules/qtdeclarative.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/qt-6/modules/qtdeclarative.nix b/pkgs/development/libraries/qt-6/modules/qtdeclarative.nix
index 76231f866efe..c0c8fd17cbb4 100644
--- a/pkgs/development/libraries/qt-6/modules/qtdeclarative.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtdeclarative.nix
@@ -1,5 +1,6 @@
 { qtModule
 , qtbase
+, qtlanguageserver
 , qtshadertools
 , openssl
 , python3
@@ -7,7 +8,7 @@
 
 qtModule {
   pname = "qtdeclarative";
-  qtInputs = [ qtbase qtshadertools ];
+  qtInputs = [ qtbase qtlanguageserver qtshadertools ];
   propagatedBuildInputs = [ openssl python3 ];
   preConfigure = ''
     export LD_LIBRARY_PATH="$PWD/build/lib''${LD_LIBRARY_PATH:+:}$LD_LIBRARY_PATH"
