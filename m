From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdeFrameworks.plasma-framework: aligned with QtQuick 2.12
Date: Mon, 19 Oct 2020 14:58:25 +0000
Message-ID: <101078.patch.f868c68bba38@nixpkgs.nixlore.dev>
In-Reply-To: <101078@nixpkgs.nixlore.dev>
References: <101078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101078/commits/f868c68bba38be9fdb7447d45eedae3fbd80f2c1
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aligned plasma-framework with qt5.12
see https://github.com/NixOS/nixpkgs/issues/98536
---
 .../libraries/kde-frameworks/plasma-framework.nix           | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/libraries/kde-frameworks/plasma-framework.nix b/pkgs/development/libraries/kde-frameworks/plasma-framework.nix
index 44005ec7d282..f0072c46d9b1 100644
--- a/pkgs/development/libraries/kde-frameworks/plasma-framework.nix
+++ b/pkgs/development/libraries/kde-frameworks/plasma-framework.nix
@@ -18,4 +18,10 @@ mkDerivation {
     qtquickcontrols2
   ];
   propagatedBuildInputs = [ kpackage kservice qtbase ];
+  # align QtQuick usage with qt5.12, otherwise it will be unable to find certain components
+  # see https://github.com/NixOS/nixpkgs/issues/98536
+  postPatch = ''
+    substituteInPlace src/declarativeimports/plasmaextracomponents/qml/ExpandableListItem.qml \
+      --replace "import QtQuick 2.14" "import QtQuick 2.12"
+  '';
 }
