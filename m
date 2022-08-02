From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] teamviewer: 15.35.7 -> 15.37.8
Date: Tue, 02 Aug 2022 05:02:08 +0000
Message-ID: <184729.patch.02f80418431c@nixpkgs.nixlore.dev>
In-Reply-To: <184729@nixpkgs.nixlore.dev>
References: <184729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184729/commits/02f80418431c3c503e14f981cf81a2dcead3b5f4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/remote/teamviewer/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/remote/teamviewer/default.nix b/pkgs/applications/networking/remote/teamviewer/default.nix
index f127d7c53d32..22cba536b8e7 100644
--- a/pkgs/applications/networking/remote/teamviewer/default.nix
+++ b/pkgs/applications/networking/remote/teamviewer/default.nix
@@ -26,11 +26,11 @@ mkDerivation rec {
   pname = "teamviewer";
   # teamviewer itself has not development files but the dev output removes propagated other dev outputs from runtime
   outputs = [ "out" "dev" ];
-  version = "15.35.7";
+  version = "15.37.8";
 
   src = fetchurl {
     url = "https://dl.tvcdn.de/download/linux/version_15x/teamviewer_${version}_amd64.deb";
-    sha256 = "sha256-KNUhe0c6Th2pW7+Lmo62FYdOv+8t7Z5/eQkYPN8eusc=";
+    sha256 = "sha256-IAHH8/bYp61yY+USdQ8zyEUjvZluydUG1grbKTGTPIo=";
   };
 
   unpackPhase = ''
@@ -51,7 +51,7 @@ mkDerivation rec {
       $out/share/teamviewer/tv_bin/script/{teamviewer_setup,teamviewerd.sysv,teamviewerd.service,teamviewerd.*.conf,tv-delayed-start.sh}
 
     # Teamviewer packages its own qt library files.
-    # Most of them can be replaced by nixpkgs libraries, but the following need to be used beginning at version 15.35.7
+    # Most of them can be replaced by nixpkgs libraries, but the following need to be used beginning at version 15.37.8
     # because teamviewer will not start without them, either stalling at startup or even segfaulting. In the logfiles, some missing qt libraries
     # can be observed, although they are present from nixpkgs. AutoPatchelfHook will automatically choose the included libraries, if present.
     # See https://github.com/NixOS/nixpkgs/pull/202024
