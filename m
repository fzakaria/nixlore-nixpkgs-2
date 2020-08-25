From: "Hannes Weisbach" <hannes.weisbach@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add Cocoa to propagatedBuildInputs for tk
Date: Tue, 25 Aug 2020 10:52:16 +0000
Message-ID: <96267.patch.9a42dac16775@nixpkgs.nixlore.dev>
In-Reply-To: <96267@nixpkgs.nixlore.dev>
References: <96267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96267/commits/9a42dac16775cc10973895925cfa73f8e2cb4a9a
X-GitHub-Login: hannesweisbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise packages using tk will not link correctly
---
 pkgs/development/libraries/tk/generic.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/tk/generic.nix b/pkgs/development/libraries/tk/generic.nix
index 1cbf4026cb88..720d8cc5020a 100644
--- a/pkgs/development/libraries/tk/generic.nix
+++ b/pkgs/development/libraries/tk/generic.nix
@@ -32,9 +32,10 @@ stdenv.mkDerivation {
     ++ stdenv.lib.optional enableAqua "--enable-aqua";
 
   nativeBuildInputs = [ pkgconfig ];
-  buildInputs = lib.optional enableAqua (with darwin.apple_sdk.frameworks; [ Cocoa ]);
 
-  propagatedBuildInputs = [ tcl libXft ];
+  propagatedBuildInputs = [
+    tcl libXft
+  ] ++ lib.optional enableAqua (with darwin.apple_sdk.frameworks; [ Cocoa ]);
 
   doCheck = false; # fails. can't find itself
 
