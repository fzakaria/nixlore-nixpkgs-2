From: "freezeboy" <freezeboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] elisa: build requires Qt5.14
Date: Tue, 17 Nov 2020 16:39:26 +0000
Message-ID: <104063.patch.21f82faea1ec@nixpkgs.nixlore.dev>
In-Reply-To: <104063@nixpkgs.nixlore.dev>
References: <104063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104063/commits/21f82faea1ec0fd42872bcc7a98d1fd74f3ed5d8
X-GitHub-Login: freezeboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0f6b72ead8fb92a0f000c34de42fdeb32e45f66b)
---
 pkgs/applications/kde/elisa.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/kde/elisa.nix b/pkgs/applications/kde/elisa.nix
index bd2cd529473e..9a51aa786fac 100644
--- a/pkgs/applications/kde/elisa.nix
+++ b/pkgs/applications/kde/elisa.nix
@@ -3,6 +3,7 @@
 , lib
 , extra-cmake-modules
 , kdoctools
+, qtbase
 , qtmultimedia
 , qtquickcontrols2
 , qtwebsockets
@@ -42,5 +43,6 @@ mkDerivation rec {
     description = "A simple media player for KDE";
     license = licenses.gpl3;
     maintainers = with maintainers; [ peterhoeg ];
+    broken = lib.versionOlder qtbase.version "5.14";
   };
 }
