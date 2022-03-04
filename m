From: "Heph" <srht@mrkeebs.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] going back to fetchurl
Date: Fri, 04 Mar 2022 09:50:40 +0000
Message-ID: <162740.patch.5b0c78ba8313@nixpkgs.nixlore.dev>
In-Reply-To: <162740@nixpkgs.nixlore.dev>
References: <162740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162740/commits/5b0c78ba831365af3d5d7eb196a3d2a47a35ae95
X-GitHub-Login: heph2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../feedreaders/comitium/default.nix           | 18 +++++++++++++-----
 pkgs/top-level/all-packages.nix                |  2 +-
 2 files changed, 14 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/networking/feedreaders/comitium/default.nix b/pkgs/applications/networking/feedreaders/comitium/default.nix
index 242414f46eb8..26408ad9219f 100644
--- a/pkgs/applications/networking/feedreaders/comitium/default.nix
+++ b/pkgs/applications/networking/feedreaders/comitium/default.nix
@@ -1,17 +1,25 @@
-{ buildGoModule, scdoc, fetchgit, lib }:
+{ buildGoModule, scdoc, fetchurl, lib }:
 
 buildGoModule rec {
   pname = "comitium";
   version = "1.8.1";
 
-  src = fetchgit {
-    url = "git://git.nytpu.com/comitium";
-    rev = "cf20f5877ef1fa258849f8a283dbd4080a96eb83";
-    sha256 = "01k09q9376lw8v2gh32anzf44139nym2acir11h8zpcsrb8ka9n5";
+  src = fetchurl {
+    url = "https://git.nytpu.com/${pname}/snapshot/${pname}-${version}.tar.bz2";
+    sha256 = "0xvnv8wmgpyl16vignnf8mfkah6agc5j83nnz04hk7kk1ai0y5j7";
   };
 
   nativeBuildInputs = [ scdoc ];
 
+  buildPhase = ''
+    make COMMIT=tarball
+  '';
+
+  installPhase = ''
+    make PREFIX=$out install
+  '';
+
+  doCheck = false;
   vendorSha256 = "sha256-6xtXTmSqaN2me0kyRk948ASNNtv7P5XBvtv9UWjNHoo=";
 
   meta = with lib; {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 51c095038675..62ac3ac5bc3b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -305,7 +305,7 @@ with pkgs;
 
   comedilib = callPackage ../development/libraries/comedilib {  };
 
-  comitium = callPackage ../pkgs/applications/networking/feedreaders/comitium { };
+  comitium = callPackage ../applications/networking/feedreaders/comitium {  };
 
   commitlint = nodePackages."@commitlint/cli";
 
