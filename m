From: "Mark Vainomaa" <mikroskeem@mikroskeem.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] ociTools: implement extraOciConfig argument
Date: Tue, 13 Jul 2021 01:04:29 +0000
Message-ID: <130061.patch.5818d653e4af@nixpkgs.nixlore.dev>
In-Reply-To: <130061@nixpkgs.nixlore.dev>
References: <130061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130061/commits/5818d653e4af21c2177a5309e3729e2ce9dae225
X-GitHub-Login: mikroskeem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/oci-tools/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/oci-tools/default.nix b/pkgs/build-support/oci-tools/default.nix
index 51bec3b3ad21..52805d9e086a 100644
--- a/pkgs/build-support/oci-tools/default.nix
+++ b/pkgs/build-support/oci-tools/default.nix
@@ -7,6 +7,7 @@
     , os ? "linux"
     , arch ? "x86_64"
     , readonly ? false
+    , extraOciConfig ? {}
     }:
   let
     sysMounts = {
@@ -45,7 +46,7 @@
         options = [ "nosuid" "noexec" "nodev" "relatime" "ro" ];
       };
     };
-    config = writeText "config.json" (builtins.toJSON {
+    merged = lib.recursiveUpdate {
       ociVersion = "1.0.0";
       platform = {
         inherit os arch;
@@ -66,7 +67,8 @@
       mounts = lib.mapAttrsToList (destination: { type, source, options ? null }: {
         inherit destination type source options;
       }) sysMounts;
-    });
+    } extraOciConfig;
+    config = writeText "config.json" (builtins.toJSON merged);
   in
     runCommand "oci-image" {} ''
       set -o pipefail
