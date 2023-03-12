From: "Bob van der Linden" <bobvanderlinden@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/13] pjsip: reorder derivation properties
Date: Sun, 12 Mar 2023 19:41:29 +0000
Message-ID: <220884.patch.3521d684ca31@nixpkgs.nixlore.dev>
In-Reply-To: <220884@nixpkgs.nixlore.dev>
References: <220884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220884/commits/3521d684ca313b5d71ddd8a83f55029547f58cd0
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/pjsip/default.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/networking/pjsip/default.nix b/pkgs/applications/networking/pjsip/default.nix
index 4fc06d7819ba..a95590b4ca17 100644
--- a/pkgs/applications/networking/pjsip/default.nix
+++ b/pkgs/applications/networking/pjsip/default.nix
@@ -49,22 +49,22 @@ stdenv.mkDerivation rec {
     ++ lib.optional stdenv.isLinux alsa-lib
     ++ lib.optionals stdenv.isDarwin [ AppKit CoreFoundation Security ];
 
-  preConfigure = ''
-    export LD=$CC
-  '';
-
   postBuild = lib.optionalString pythonSupport ''
     make -C pjsip-apps/src/swig/python
   '';
 
-  outputs = [ "out" ]
-    ++ lib.optional pythonSupport "py";
+  preConfigure = ''
+    export LD=$CC
+  '';
 
   configureFlags = [ "--enable-shared" ]
     # darwin-ssl is a deprecated SSL library that requires
     # a more recent version of Apple SDK 10 which is not in nixpkgs.
     ++ lib.optional stdenv.isDarwin "--disable-darwin-ssl";
 
+  outputs = [ "out" ]
+    ++ lib.optional pythonSupport "py";
+
   postInstall = ''
     mkdir -p $out/bin
     cp pjsip-apps/bin/pjsua-* $out/bin/pjsua
