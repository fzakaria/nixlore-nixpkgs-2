From: "Bob van der Linden" <bobvanderlinden@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/13] pjsip: use darwin callPackage
Date: Sun, 12 Mar 2023 19:41:35 +0000
Message-ID: <220884.patch.143a4ffb2cb3@nixpkgs.nixlore.dev>
In-Reply-To: <220884@nixpkgs.nixlore.dev>
References: <220884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220884/commits/143a4ffb2cb3955f623bc2b4c6a6b2453dd73013
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/pjsip/default.nix | 5 +----
 pkgs/top-level/all-packages.nix                | 4 +---
 2 files changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/networking/pjsip/default.nix b/pkgs/applications/networking/pjsip/default.nix
index 145be2915a3f..8b114e0015c3 100644
--- a/pkgs/applications/networking/pjsip/default.nix
+++ b/pkgs/applications/networking/pjsip/default.nix
@@ -54,10 +54,7 @@ stdenv.mkDerivation rec {
     make -C pjsip-apps/src/swig/python
   '';
 
-  configureFlags = [ "--enable-shared" ]
-    # darwin-ssl is a deprecated SSL library that requires
-    # a more recent version of Apple SDK 10 which is not in nixpkgs.
-    ++ lib.optional stdenv.isDarwin "--disable-darwin-ssl";
+  configureFlags = [ "--enable-shared" ];
 
   outputs = [ "out" ]
     ++ lib.optional pythonSupport "py";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 98ee1f06f7f1..a192ca5060a3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -38516,9 +38516,7 @@ with pkgs;
 
   physlock = callPackage ../misc/screensavers/physlock { };
 
-  pjsip = callPackage ../applications/networking/pjsip {
-    inherit (darwin.apple_sdk.frameworks) AppKit CoreFoundation Security;
-  };
+  pjsip = darwin.apple_sdk_11_0.callPackage ../applications/networking/pjsip { };
 
   pounce = callPackage ../servers/pounce { };
 
