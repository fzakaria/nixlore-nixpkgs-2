From: "DavidCromp" <davidcrompton1192@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] Move xcbuild to nativeBuildInputs
Date: Thu, 10 Nov 2022 22:39:21 +0000
Message-ID: <200597.patch.160b164ea88e@nixpkgs.nixlore.dev>
In-Reply-To: <200597@nixpkgs.nixlore.dev>
References: <200597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200597/commits/160b164ea88e682f9b0a2941a348c61d27582580
X-GitHub-Login: CyborgPotato
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Azat Bahawi <azat+github@bahawi.net>
---
 pkgs/development/tools/tic80/default.nix | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/tools/tic80/default.nix b/pkgs/development/tools/tic80/default.nix
index 469cda214149..d2d43bcc740f 100644
--- a/pkgs/development/tools/tic80/default.nix
+++ b/pkgs/development/tools/tic80/default.nix
@@ -19,14 +19,12 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     cmake
-  ];
-
-  buildInputs = [
-    # Ruby support!
     ruby
-  ] ++ lib.optional stdenv.isDarwin ([
+  ] ++ lib.optionals stdenv.isDarwin [
     xcbuild
-  ] ++ [
+  ];
+
+  buildInputs = lib.optionals stdenv.isDarwin [
     AVFoundation
     AudioUnit
     Cocoa
@@ -34,7 +32,7 @@ stdenv.mkDerivation rec {
     CoreServices
     ForceFeedback
     OpenGL
-  ]);
+  ];
 
   postInstall =
     if stdenv.isDarwin then ''
