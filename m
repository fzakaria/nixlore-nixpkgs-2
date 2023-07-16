From: "Alexander Khodyrev" <a@akho.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tcl: fix #243831
Date: Sun, 16 Jul 2023 18:48:03 +0000
Message-ID: <243838.patch.8d0dce91bc01@nixpkgs.nixlore.dev>
In-Reply-To: <243838@nixpkgs.nixlore.dev>
References: <243838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243838/commits/8d0dce91bc0190eab64811aa40c9ae021891032f
X-GitHub-Login: akho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add a dependency on tzdata, use tzdata's zoneinfo in clock.tcl. Remove
other paths clock.tcl may try to use for zoneinfo to avoid non-store dependency.
---
 pkgs/development/interpreters/tcl/generic.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/interpreters/tcl/generic.nix b/pkgs/development/interpreters/tcl/generic.nix
index 6ce6e35189bf..894ed91de5c9 100644
--- a/pkgs/development/interpreters/tcl/generic.nix
+++ b/pkgs/development/interpreters/tcl/generic.nix
@@ -1,4 +1,5 @@
 { lib, stdenv, callPackage, makeSetupHook
+, tzdata
 
 # Version specific stuff
 , release, version, src
@@ -15,6 +16,14 @@ let
 
       setOutputFlags = false;
 
+      postPatch = ''
+        substituteInPlace library/clock.tcl \
+          --replace "/usr/share/zoneinfo" "${tzdata}/share/zoneinfo" \
+          --replace "/usr/share/lib/zoneinfo" "" \
+          --replace "/usr/lib/zoneinfo" "" \
+          --replace "/usr/local/etc/zoneinfo" ""
+      '';
+
       preConfigure = ''
         cd unix
       '';
