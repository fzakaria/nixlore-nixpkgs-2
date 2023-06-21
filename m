From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] plasma-sdk: fix build
Date: Wed, 21 Jun 2023 03:53:37 +0000
Message-ID: <238875.patch.1adb98e21f8c@nixpkgs.nixlore.dev>
In-Reply-To: <238875@nixpkgs.nixlore.dev>
References: <238875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238875/commits/1adb98e21f8c47c35fba200bd77747347b7d3eef
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a1399760826319c99d01f5870df3d95efb281f79)
---
 pkgs/desktops/plasma-5/plasma-sdk.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/desktops/plasma-5/plasma-sdk.nix b/pkgs/desktops/plasma-5/plasma-sdk.nix
index e92521c148b6..04f73c13ead7 100644
--- a/pkgs/desktops/plasma-5/plasma-sdk.nix
+++ b/pkgs/desktops/plasma-5/plasma-sdk.nix
@@ -16,11 +16,16 @@
 , ktexteditor
 , kwidgetsaddons
 , kdoctools
-, qtbase
 }:
 
 mkDerivation {
   pname = "plasma-sdk";
+
+  # work around build failure due to duplicate docs
+  # see: https://invent.kde.org/plasma/plasma-sdk/-/issues/5
+  # FIXME: remove when fixed
+  postPatch = "rm -rf po/nl/docs/plasma-sdk";
+
   nativeBuildInputs = [ extra-cmake-modules kdoctools ];
   buildInputs = [
     karchive
