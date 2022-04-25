From: "Marc Jakobi" <mrcjkb89@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/applications/misc/ranger/default.nix
Date: Mon, 25 Apr 2022 21:30:21 +0000
Message-ID: <170328.patch.bf778936f360@nixpkgs.nixlore.dev>
In-Reply-To: <170328@nixpkgs.nixlore.dev>
References: <170328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170328/commits/bf778936f36014cd9c8c1d2e2dc25f4dcf454332
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apply PR suggestion

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/applications/misc/ranger/default.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/misc/ranger/default.nix b/pkgs/applications/misc/ranger/default.nix
index 8042b4c1f13b..95f85430ba0b 100644
--- a/pkgs/applications/misc/ranger/default.nix
+++ b/pkgs/applications/misc/ranger/default.nix
@@ -22,11 +22,10 @@ python3Packages.buildPythonApplication rec {
   propagatedBuildInputs = [
     less
     file
-  ]
-    ++ lib.optionals (imagePreviewSupport) [ python3Packages.pillow ]
-    ++ lib.optionals (neoVimSupport) [ python3Packages.pynvim ]
-    ++ lib.optionals (improvedEncodingDetection) [ python3Packages.chardet ]
-    ++ lib.optionals (rightToLeftTextSupport) [ python3Packages.python-bidi ];
+  ] ++ lib.optionals imagePreviewSupport [ python3Packages.pillow ]
+    ++ lib.optionals neoVimSupport [ python3Packages.pynvim ]
+    ++ lib.optionals improvedEncodingDetection [ python3Packages.chardet ]
+    ++ lib.optionals rightToLeftTextSupport [ python3Packages.python-bidi ];
 
   preConfigure = ''
     ${lib.optionalString (highlight != null) ''
