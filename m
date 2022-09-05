From: "Brad Langhorst" <langhorst@neb.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] domoticz: add zwave support
Date: Mon, 05 Sep 2022 04:16:09 +0000
Message-ID: <189802.patch.33f45c309f56@nixpkgs.nixlore.dev>
In-Reply-To: <189802@nixpkgs.nixlore.dev>
References: <189802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189802/commits/33f45c309f569cf28e2378cdca5e5bd776779ead
X-GitHub-Login: bwlang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/domoticz/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/domoticz/default.nix b/pkgs/servers/domoticz/default.nix
index 2ed4f5f26536..8c3c607a7f60 100644
--- a/pkgs/servers/domoticz/default.nix
+++ b/pkgs/servers/domoticz/default.nix
@@ -14,7 +14,8 @@
   curl,
   git,
   libusb-compat-0_1,
-  cereal
+  cereal,
+  openzwave
 }:
 
 stdenv.mkDerivation rec {
@@ -42,6 +43,7 @@ stdenv.mkDerivation rec {
     git
     libusb-compat-0_1
     cereal
+    openzwave
   ];
 
   nativeBuildInputs = [
@@ -60,6 +62,7 @@ stdenv.mkDerivation rec {
     "-DUSE_OPENSSL_STATIC=false"
     "-DUSE_STATIC_BOOST=false"
     "-DUSE_BUILTIN_MINIZIP=true"
+    "-DUSE_STATIC_OPENZWAVE=false"
   ];
 
   installPhase = ''
