From: "Hannes Weisbach" <hannes.weisbach@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kicad: use the same wxGTK version for KiCad and for wxPython
Date: Thu, 24 Sep 2020 09:42:42 +0000
Message-ID: <98634.patch.fa72841d944a@nixpkgs.nixlore.dev>
In-Reply-To: <98634@nixpkgs.nixlore.dev>
References: <98634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98634/commits/fa72841d944a9969a2f0d8725792adab7172bba7
X-GitHub-Login: hannesweisbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since wxPython is used in KiCad to enable scripting via Python I think the
right thing to do is to use the same version of wxGTK for both KiCad and
wxPython.
---
 .../science/electronics/kicad/default.nix            | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/science/electronics/kicad/default.nix b/pkgs/applications/science/electronics/kicad/default.nix
index e5ce1f0092e2..c7ec3f351860 100644
--- a/pkgs/applications/science/electronics/kicad/default.nix
+++ b/pkgs/applications/science/electronics/kicad/default.nix
@@ -16,6 +16,7 @@
 }:
 
 assert ngspiceSupport -> libngspice != null;
+assert scriptingSupport -> stable;
 
 with lib;
 let
@@ -25,16 +26,19 @@ let
   versions =  import ./versions.nix;
   versionConfig = versions.${baseName};
 
-  wxGTK = if (stable)
+  python = python3;
+  wxPython = python.pkgs.wxPython_4_0;
+
+  wxGTK = if (scriptingSupport)
+    # build Kicad with same wxWidgets as wxPython, see #98634
+    then wxPython.wxGTK
+    else if (stable)
     # wxGTK3x may default to withGtk2 = false, see #73145
     then wxGTK30.override { withGtk2 = false; }
     # wxGTK31 currently introduces an issue with opening the python interpreter in pcbnew
     # but brings high DPI support?
     else wxGTK31.override { withGtk2 = false; };
 
-  python = python3;
-  wxPython = python.pkgs.wxPython_4_0;
-
 in
 stdenv.mkDerivation rec {
 
