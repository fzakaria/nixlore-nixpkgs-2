From: "OPNA2608" <christoph.neidahl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] lomiri.lomiri-ui-toolkit: Fix Qt 5.15.11 compatibility
Date: Wed, 05 Jul 2023 16:50:25 +0000
Message-ID: <241717.patch.91e83405ae37@nixpkgs.nixlore.dev>
In-Reply-To: <241717@nixpkgs.nixlore.dev>
References: <241717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241717/commits/91e83405ae37bd38b5f550c90b7a205d6049d479
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../lomiri/qml/lomiri-ui-toolkit/default.nix        | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/pkgs/desktops/lomiri/qml/lomiri-ui-toolkit/default.nix b/pkgs/desktops/lomiri/qml/lomiri-ui-toolkit/default.nix
index 9686699be171..85905956fe0d 100644
--- a/pkgs/desktops/lomiri/qml/lomiri-ui-toolkit/default.nix
+++ b/pkgs/desktops/lomiri/qml/lomiri-ui-toolkit/default.nix
@@ -65,6 +65,14 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://gitlab.com/ubports/development/core/lomiri-ui-toolkit/-/commit/a8324d670b813a48ac7d48aa0bc013773047a01d.patch";
       hash = "sha256-W6q3LuQqWmUVSBzORcJsTPoLfbWwytABMDR6JITHrDI=";
     })
+
+    # Fix Qt 5.15.11 compatibility
+    # Remove when version > 1.3.5011
+    (fetchpatch {
+      name = "0004-lomiri-ui-toolkit-Fix-compilation-with-Qt-5.15.11.patch";
+      url = "https://gitlab.com/ubports/development/core/lomiri-ui-toolkit/-/commit/4f999077dc6bc5591bdfede64fd21cb3acdcaac1.patch";
+      hash = "sha256-5VCQFOykxgspNBxH94XYuBpdHsH9a3+8FwV6xQE55Xc=";
+    })
   ];
 
   postPatch = ''
@@ -186,8 +194,11 @@ stdenv.mkDerivation (finalAttrs: {
       "recreateview"
       "subtheming"
       "swipearea"
+
+      # Intended scaling value gets overridden since Qt 5.15.11
+      "dpr1"
     ]}; do
-      sed -i -e "/$badUnitTest/d" tests/unit/unit.pro
+      sed -i -e "/$badUnitTest/d" tests/unit/unit.pro tests/unit/units/units.pro
     done
 
     # These tests don't fail explicitly, but issue warnings that the test suite doesn't expect, which it turns into errors
