From: "Heph" <srht@mrkeebs.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] change to fetchgit
Date: Fri, 04 Mar 2022 09:50:39 +0000
Message-ID: <162740.patch.2a0dada7a7b8@nixpkgs.nixlore.dev>
In-Reply-To: <162740@nixpkgs.nixlore.dev>
References: <162740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162740/commits/2a0dada7a7b8998db0488f50fcbc5e59dc5d0e6d
X-GitHub-Login: heph2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../feedreaders/comitium/default.nix           | 18 +++++-------------
 1 file changed, 5 insertions(+), 13 deletions(-)

diff --git a/pkgs/applications/networking/feedreaders/comitium/default.nix b/pkgs/applications/networking/feedreaders/comitium/default.nix
index 948ef326208e..242414f46eb8 100644
--- a/pkgs/applications/networking/feedreaders/comitium/default.nix
+++ b/pkgs/applications/networking/feedreaders/comitium/default.nix
@@ -1,25 +1,17 @@
-{ buildGoModule, scdoc, fetchurl, lib }:
+{ buildGoModule, scdoc, fetchgit, lib }:
 
 buildGoModule rec {
   pname = "comitium";
   version = "1.8.1";
 
-  src = fetchurl {
-    url = "https://git.nytpu.com/comitium/snapshot/${pname}-${version}.tar.bz2";
-    sha256 = "0xvnv8wmgpyl16vignnf8mfkah6agc5j83nnz04hk7kk1ai0y5j7";
+  src = fetchgit {
+    url = "git://git.nytpu.com/comitium";
+    rev = "cf20f5877ef1fa258849f8a283dbd4080a96eb83";
+    sha256 = "01k09q9376lw8v2gh32anzf44139nym2acir11h8zpcsrb8ka9n5";
   };
 
   nativeBuildInputs = [ scdoc ];
 
-  buildPhase = ''
-    make COMMIT=tarball
-  '';
-
-  installPhase = ''
-    make PREFIX=$out install
-  '';
-
-  doCheck = false;
   vendorSha256 = "sha256-6xtXTmSqaN2me0kyRk948ASNNtv7P5XBvtv9UWjNHoo=";
 
   meta = with lib; {
