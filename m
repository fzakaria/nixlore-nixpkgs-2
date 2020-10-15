From: "Owen Lynch" <root@owenlynch.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] inkscape: add option for extra python packages
Date: Thu, 15 Oct 2020 08:15:47 +0000
Message-ID: <100565.patch.c76cf6a127f9@nixpkgs.nixlore.dev>
In-Reply-To: <100565@nixpkgs.nixlore.dev>
References: <100565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100565/commits/c76cf6a127f9d30e0c79319404295a65f2130ce8
X-GitHub-Login: olynch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/inkscape/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/graphics/inkscape/default.nix b/pkgs/applications/graphics/inkscape/default.nix
index 810b19ba90a6..f923b6646418 100644
--- a/pkgs/applications/graphics/inkscape/default.nix
+++ b/pkgs/applications/graphics/inkscape/default.nix
@@ -4,6 +4,7 @@
 , cairo
 , cmake
 , double-conversion
+, extraPythonPackages ? (pk: [])
 , fetchurl
 , gettext
 , gdl
@@ -46,7 +47,7 @@ let
       numpy
       lxml
       scour
-    ]);
+    ] ++ extraPythonPackages ps);
 in
 stdenv.mkDerivation rec {
   pname = "inkscape";
