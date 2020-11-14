From: "SCOTT-HAMILTON" <sgn.hamilton+github@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] elisa: backporting Qt < 5.14 fix
Date: Sat, 14 Nov 2020 11:28:00 +0000
Message-ID: <103802.patch.87c6863a8275@nixpkgs.nixlore.dev>
In-Reply-To: <103802@nixpkgs.nixlore.dev>
References: <103802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103802/commits/87c6863a8275868ade869665faf55bb0f20034dd
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/kde/elisa.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/applications/kde/elisa.nix b/pkgs/applications/kde/elisa.nix
index 9a51aa786fac..b55ee099b7f9 100644
--- a/pkgs/applications/kde/elisa.nix
+++ b/pkgs/applications/kde/elisa.nix
@@ -1,5 +1,6 @@
 { mkDerivation
 , fetchFromGitHub
+, fetchpatch
 , lib
 , extra-cmake-modules
 , kdoctools
@@ -21,6 +22,14 @@
 mkDerivation rec {
   name = "elisa";
 
+  patches = [
+    # Backporting build fix for QT < 5.14
+    (fetchpatch {
+      url = "https://invent.kde.org/multimedia/elisa/-/commit/159134b4716f07eb1d4ecbaeaae6e1c342088ef0.patch";
+      sha256 = "1ijlmmlfzwvmpkb5dnpmg552zz5y5b02spmfd7kz0z1g08cfxdhi";
+    })
+  ];
+
   buildInputs = [ libvlc ];
 
   nativeBuildInputs = [ extra-cmake-modules kdoctools ];
