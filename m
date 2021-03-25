From: "seb314" <sebastian.bachem@tum.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] jamulus: clarify gpl2Plus; update github owner
Date: Thu, 25 Mar 2021 06:48:12 +0000
Message-ID: <117558.patch.af7247a79c14@nixpkgs.nixlore.dev>
In-Reply-To: <117558@nixpkgs.nixlore.dev>
References: <117558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117558/commits/af7247a79c140903aa604d27742142e4ccde37f2
X-GitHub-Login: seb314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

license clarified according to e.g.
https://github.com/jamulussoftware/jamulus/issues/1330#issuecomment-805271880
as suggested by
https://github.com/NixOS/nixpkgs#issuecomment-804793871

the github owner was apparently changed:
https://github.com/corrados/jamulus
redirects to
https://github.com/jamulussoftware/jamulus
now.
I assume that creating this redirect requires control
of the original account; so that we can infer that the
transfer is intentional and "authorized" (and the new
repo is not some malicious malware fork or something)
---
 pkgs/applications/audio/jamulus/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/audio/jamulus/default.nix b/pkgs/applications/audio/jamulus/default.nix
index 23f532c9a272..4c7e2ccecd8a 100644
--- a/pkgs/applications/audio/jamulus/default.nix
+++ b/pkgs/applications/audio/jamulus/default.nix
@@ -1,11 +1,11 @@
-{ mkDerivation, lib, fetchFromGitHub, fetchpatch, pkg-config, qtscript, qmake, libjack2
+{ mkDerivation, lib, fetchFromGitHub, pkg-config, qtscript, qmake, libjack2
 }:
 
 mkDerivation rec {
   pname = "jamulus";
   version = "3.7.0";
   src = fetchFromGitHub {
-    owner = "corrados";
+    owner = "jamulussoftware";
     repo = "jamulus";
     rev = "r${lib.replaceStrings [ "." ] [ "_" ] version}";
     sha256 = "sha256-8zCPT0jo4ExgmZWxGinumv3JauH4csM9DtuHmOiJQAM=";
@@ -20,7 +20,7 @@ mkDerivation rec {
     description = "Enables musicians to perform real-time jam sessions over the internet";
     longDescription = "You also need to enable JACK and should enable several real-time optimizations. See project website for details";
     homepage = "https://github.com/corrados/jamulus/wiki";
-    license = lib.licenses.gpl2; # linked in git repo, at least
+    license = lib.licenses.gpl2Plus; # readme says gpl2; .cpp and .h source files also say "... or (at your option) any later"
     platforms = lib.platforms.linux;
     maintainers = [ lib.maintainers.seb314 ];
   };
