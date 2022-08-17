From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] claws-mail: fix build with perl >= 5.35.2
Date: Wed, 17 Aug 2022 15:59:19 +0000
Message-ID: <187144.patch.9e97aec876b2@nixpkgs.nixlore.dev>
In-Reply-To: <187144@nixpkgs.nixlore.dev>
References: <187144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187144/commits/9e97aec876b2f5b684fb87974eb4058a87ce1df6
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/mailreaders/claws-mail/default.nix        | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/mailreaders/claws-mail/default.nix b/pkgs/applications/networking/mailreaders/claws-mail/default.nix
index 93160a6e7b5e..6383f0f9790b 100644
--- a/pkgs/applications/networking/mailreaders/claws-mail/default.nix
+++ b/pkgs/applications/networking/mailreaders/claws-mail/default.nix
@@ -1,4 +1,5 @@
-{ stdenv, lib, fetchgit, wrapGAppsHook, autoreconfHook, bison, flex
+{ stdenv, lib, fetchgit, fetchpatch
+, wrapGAppsHook, autoreconfHook, bison, flex
 , curl, gtk3, pkg-config, python3, shared-mime-info
 , glib-networking, gsettings-desktop-schemas
 
@@ -110,6 +111,12 @@ in stdenv.mkDerivation rec {
 
   patches = [
     ./mime.patch
+
+    # Fix build with perl >= 5.35.2
+    (fetchpatch {
+      url = "https://git.claws-mail.org/?p=claws.git;a=patch;h=5fee50c54a370fdfb5241bd4c4c16281a741762e";
+      hash = "sha256-dO8g77IvnT1cB3kbCk/F1SgiQkZneqHQuwTTAZ1q8KY=";
+    })
   ];
 
   preConfigure = ''
