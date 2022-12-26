From: "Pavol Rusnak" <pavol@rusnak.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] verilog: bump tests, enable tests on darwin
Date: Mon, 26 Dec 2022 12:49:59 +0000
Message-ID: <207826.patch.e941262b0f48@nixpkgs.nixlore.dev>
In-Reply-To: <207826@nixpkgs.nixlore.dev>
References: <207826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207826/commits/e941262b0f48bc8c059201906133956ed5a7a47e
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/electronics/verilog/default.nix           | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/science/electronics/verilog/default.nix b/pkgs/applications/science/electronics/verilog/default.nix
index 0aa9091a86d2..4994a1db7b2a 100644
--- a/pkgs/applications/science/electronics/verilog/default.nix
+++ b/pkgs/applications/science/electronics/verilog/default.nix
@@ -12,11 +12,14 @@
 }:
 
 let
+  # iverilog-test has been merged to the main iverilog main source tree
+  # in January 2022, so it won't be longer necessary.
+  # For now let's fetch it from the separate repo, since 11.0 was released in 2020.
   iverilog-test = fetchFromGitHub {
     owner  = "steveicarus";
     repo   = "ivtest";
-    rev    = "253609b89576355b3bef2f91e90db62223ecf2be";
-    sha256 = "18i7jlr2csp7mplcrwjhllwvb6w3v7x7mnx7vdw48nd3g5scrydx";
+    rev    = "a19e629a1879801ffcc6f2e6256ca435c20570f3";
+    sha256 = "sha256-3EkmrAXU0/mRxrxp5Hy7C3yWTVK16L+tPqqeEryY/r8=";
   };
 in
 stdenv.mkDerivation rec {
@@ -38,10 +41,6 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
-  # tests try to access /proc/ which does not exist on darwin
-  # Cannot locate IVL modules : couldn't get command path from OS.
-  doCheck = !stdenv.isDarwin;
-
   installCheckInputs = [ perl ];
 
   installCheckPhase = ''
