From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] rsync: re-add enableCopyDevicesPatch, warn that it's obsolete
Date: Mon, 22 Aug 2022 14:50:31 +0000
Message-ID: <187893.patch.2b431231c381@nixpkgs.nixlore.dev>
In-Reply-To: <187893@nixpkgs.nixlore.dev>
References: <187893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187893/commits/2b431231c381f99fe98ce4ec31b13d393a3baa60
X-GitHub-Login: Ma27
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
 
