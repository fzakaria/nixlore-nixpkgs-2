From: "bolive-hax" <flandre@no.where>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/12] updated + working
Date: Thu, 16 Feb 2023 23:03:53 +0000
Message-ID: <216713.patch.c784691d6e2b@nixpkgs.nixlore.dev>
In-Reply-To: <216713@nixpkgs.nixlore.dev>
References: <216713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216713/commits/c784691d6e2b4d8b5dae3739867c18c3671cbdf7
X-GitHub-Login: bolives-hax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/rutorrent.nix          | 2 ++
 pkgs/applications/networking/p2p/rutorrent/default.nix | 2 +-
 2 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/rutorrent.nix b/nixos/modules/services/web-apps/rutorrent.nix
index eea200ca8d22..e32aec081a2e 100644
--- a/nixos/modules/services/web-apps/rutorrent.nix
+++ b/nixos/modules/services/web-apps/rutorrent.nix
@@ -176,6 +176,8 @@ in {
 
                 $XMLRPCMountPoint = "/RPC2";		// DO NOT DELETE THIS LINE!!! DO NOT COMMENT THIS LINE!!!
 
+                $throttleMaxSpeed = 327625*1024;
+
                 $pathToExternals = array(
                   "php" 	=> "${pkgs.php}/bin/php",			// Something like /usr/bin/php. If empty, will be found in PATH.
                   "curl"	=> "${pkgs.curl}/bin/curl",			// Something like /usr/bin/curl. If empty, will be found in PATH.
diff --git a/pkgs/applications/networking/p2p/rutorrent/default.nix b/pkgs/applications/networking/p2p/rutorrent/default.nix
index 1b22c27b29a5..eeff6207d915 100644
--- a/pkgs/applications/networking/p2p/rutorrent/default.nix
+++ b/pkgs/applications/networking/p2p/rutorrent/default.nix
@@ -8,7 +8,7 @@ stdenv.mkDerivation rec {
     owner = "Novik";
     repo = "ruTorrent";
     rev = "v${version}";
-    sha256 = "GmAF1doqkEX2xyu+hsvchwNuXs8xvtYs4s14MPcxKKk=";
+    sha256 = "Hkh2fWaZpJLxUYaojR97XVQWXTRzmFkQe4xKsmY1E8M=";
   };
 
   installPhase = ''
