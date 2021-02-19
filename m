From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] claws-mail{,-gtk3}: set version for gtk3 to 3.99.0
Date: Fri, 19 Feb 2021 00:53:52 +0000
Message-ID: <113663.patch.c2349bf05245@nixpkgs.nixlore.dev>
In-Reply-To: <113663@nixpkgs.nixlore.dev>
References: <113663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113663/commits/c2349bf052456733017396696286627fd061a800
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/mailreaders/claws-mail/default.nix            | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/mailreaders/claws-mail/default.nix b/pkgs/applications/networking/mailreaders/claws-mail/default.nix
index 3d28300affc8..a9cea58902a1 100644
--- a/pkgs/applications/networking/mailreaders/claws-mail/default.nix
+++ b/pkgs/applications/networking/mailreaders/claws-mail/default.nix
@@ -56,17 +56,15 @@
 with lib;
 
 let
-  version = "3.17.8";
+  version = if useGtk3 then "3.99.0" else "3.17.8";
 
   # The official release uses gtk2 and contains the version tag.
   gtk2src = {
-    rev = version;
     sha256 = "0l4f8q11iyj8pi120lrapgq51k5j64xf0jlczkzbm99rym752ch5";
   };
 
   # The corresponding commit in the gtk3 branch.
   gtk3src = {
-    rev = "3.99.0";
     sha256 = "176h1swh1zx6dqyzfz470x4a1xicnv0zhy8ir47k7p23g6y17i2k";
   };
 
@@ -119,6 +117,7 @@ in stdenv.mkDerivation rec {
   inherit version;
 
   src = fetchgit ({
+    rev = version;
     url = "git://git.claws-mail.org/claws.git";
   } // (if useGtk3 then gtk3src else gtk2src));
 
