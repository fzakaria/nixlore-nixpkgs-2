From: =?utf-8?q?Andr=C3=A9_Silva?= <andrerfosilva@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gmic-qt: fix build error on filter translation scripts
Date: Sun, 15 Jan 2023 15:34:10 +0000
Message-ID: <210937.patch.d664fb98b675@nixpkgs.nixlore.dev>
In-Reply-To: <210937@nixpkgs.nixlore.dev>
References: <210937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210937/commits/d664fb98b6753cad575d97978d594303b608ea0c
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/graphics/gmic-qt/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/tools/graphics/gmic-qt/default.nix b/pkgs/tools/graphics/gmic-qt/default.nix
index 5da3c45d0049..a937ea51784a 100644
--- a/pkgs/tools/graphics/gmic-qt/default.nix
+++ b/pkgs/tools/graphics/gmic-qt/default.nix
@@ -2,6 +2,7 @@
 , mkDerivation
 , variant ? "standalone"
 , fetchFromGitHub
+, fetchpatch
 , cmake
 , pkg-config
 , ninja
@@ -94,6 +95,15 @@ mkDerivation rec {
     "-DENABLE_SYSTEM_GMIC:BOOL=ON"
   ];
 
+  patches = [
+    # NOTE: this should be removed when a new version is released.
+    (fetchpatch {
+      name = "fix_filter_translation_scripts.patch";
+      url = "https://github.com/c-koi/gmic-qt/commit/ccb9f29eda239d0c80663593cd90a6548c935b39.patch";
+      sha256 = "sha256-OzuJ6yGuDJweQ+1uin/pmJqZV79bN9E1Zuo+0iciwzg=";
+    })
+  ];
+
   postPatch = ''
     patchShebangs \
       translations/filters/csv2ts.sh \
