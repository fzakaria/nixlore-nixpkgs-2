From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/62] rsync: re-add enableCopyDevicesPatch, warn that it's obsolete
Date: Wed, 31 Aug 2022 10:16:02 +0000
Message-ID: <189097.patch.30b436102620@nixpkgs.nixlore.dev>
In-Reply-To: <189097@nixpkgs.nixlore.dev>
References: <189097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189097/commits/30b43610262008b2992e9d39fe0578f9c8c4d716
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/sync/rsync/default.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/sync/rsync/default.nix b/pkgs/applications/networking/sync/rsync/default.nix
index d7ddd4cd0d3a..42596962c50a 100644
--- a/pkgs/applications/networking/sync/rsync/default.nix
+++ b/pkgs/applications/networking/sync/rsync/default.nix
@@ -16,9 +16,16 @@
 , enableZstd ? true
 , zstd
 , nixosTests
+, enableCopyDevicesPatch ? false
 }:
 
-stdenv.mkDerivation rec {
+let
+  mkDerivation = lib.warnIf
+    enableCopyDevicesPatch
+    "enableCopyDevicesPatch in pkgs.rsync is not needed anymore"
+    stdenv.mkDerivation;
+in
+mkDerivation rec {
   pname = "rsync";
   version = "3.2.5";
 
