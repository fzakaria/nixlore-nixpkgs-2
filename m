From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] override version detection
Date: Mon, 21 Nov 2022 05:48:34 +0000
Message-ID: <202145.patch.c7a3f1e2d316@nixpkgs.nixlore.dev>
In-Reply-To: <202145@nixpkgs.nixlore.dev>
References: <202145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202145/commits/c7a3f1e2d316e83e8829d71a6a8898fc04ff33ae
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/subsurface/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/applications/misc/subsurface/default.nix b/pkgs/applications/misc/subsurface/default.nix
index 981836b5dad7..55599a87b861 100644
--- a/pkgs/applications/misc/subsurface/default.nix
+++ b/pkgs/applications/misc/subsurface/default.nix
@@ -2,6 +2,7 @@
 , stdenv
 , fetchFromGitHub
 , autoreconfHook
+, writeShellScriptBin
 , cmake
 , wrapQtAppsHook
 , pkg-config
@@ -93,6 +94,10 @@ let
     };
   };
 
+  get-version = writeShellScriptBin "get-version" ''
+    echo -n ${version}
+  '';
+
 in
 stdenv.mkDerivation {
   pname = "subsurface";
@@ -100,6 +105,10 @@ stdenv.mkDerivation {
 
   src = subsurfaceSrc;
 
+  postPatch = ''
+    install -m555 -t scripts ${lib.getExe get-version}
+  '';
+
   buildInputs = [
     bluez
     curl
