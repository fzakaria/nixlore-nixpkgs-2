From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tdesktop: override glibmm_2_68 to version 2.76.0
Date: Mon, 20 Mar 2023 02:48:13 +0000
Message-ID: <222129.patch.b6641c220935@nixpkgs.nixlore.dev>
In-Reply-To: <222129@nixpkgs.nixlore.dev>
References: <222129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222129/commits/b6641c2209354eb38d1f52c74cf89296cd0553a0
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../instant-messengers/telegram/tdesktop/default.nix   | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/instant-messengers/telegram/tdesktop/default.nix b/pkgs/applications/networking/instant-messengers/telegram/tdesktop/default.nix
index 835e2197e181..6b47401c5580 100644
--- a/pkgs/applications/networking/instant-messengers/telegram/tdesktop/default.nix
+++ b/pkgs/applications/networking/instant-messengers/telegram/tdesktop/default.nix
@@ -1,6 +1,7 @@
 { lib
 , fetchFromGitHub
 , fetchpatch
+, fetchurl
 , callPackage
 , pkg-config
 , cmake
@@ -70,6 +71,13 @@ let
       cxxStandard = "20";
     };
   };
+  glibmm = glibmm_2_68.overrideAttrs (_: {
+    version = "2.76.0";
+    src = fetchurl {
+      url = "mirror://gnome/sources/glibmm/2.76/glibmm-2.76.0.tar.xz";
+      sha256 = "sha256-hjfYDOq9lP3dbkiXCggqJkVY1KuCaE4V/8h+fvNGKrI=";
+    };
+  });
 in
 stdenv.mkDerivation rec {
   pname = "telegram-desktop";
@@ -140,7 +148,7 @@ stdenv.mkDerivation rec {
     range-v3
     tl-expected
     hunspell
-    glibmm_2_68
+    glibmm
     webkitgtk_4_1
     jemalloc
     rnnoise
