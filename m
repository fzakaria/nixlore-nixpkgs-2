From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] thunderbirdPackages: make thunderbird an alias to thunderbird-102
Date: Sun, 03 Jul 2022 08:20:51 +0000
Message-ID: <179982.patch.bddb56711113@nixpkgs.nixlore.dev>
In-Reply-To: <179982@nixpkgs.nixlore.dev>
References: <179982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179982/commits/bddb56711113e21b8a9e465e50668c569bbcd36f
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d5720b7be76fb6f292e596e9a644e7b25b3710ff)
---
 .../networking/mailreaders/thunderbird/packages.nix          | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/mailreaders/thunderbird/packages.nix b/pkgs/applications/networking/mailreaders/thunderbird/packages.nix
index b036fe6d808e..b9e436ee6016 100644
--- a/pkgs/applications/networking/mailreaders/thunderbird/packages.nix
+++ b/pkgs/applications/networking/mailreaders/thunderbird/packages.nix
@@ -1,6 +1,7 @@
 { stdenv, lib, buildMozillaMach, callPackage, fetchurl, fetchpatch, nixosTests }:
 
 rec {
+  thunderbird = thunderbird-102;
   thunderbird-91 = (buildMozillaMach rec {
     pname = "thunderbird";
     version = "91.11.0";
@@ -35,7 +36,7 @@ rec {
 
     pgoSupport = false; # console.warn: feeds: "downloadFeed: network connection unavailable"
   };
-  thunderbird = (buildMozillaMach rec {
+  thunderbird-102 = (buildMozillaMach rec {
     pname = "thunderbird";
     version = "102.0";
     application = "comm/mail";
@@ -61,7 +62,7 @@ rec {
       license = licenses.mpl20;
     };
     updateScript = callPackage ./update.nix {
-      attrPath = "thunderbird-unwrapped";
+      attrPath = "thunderbird-102-unwrapped";
     };
   }).override {
     geolocationSupport = false;
