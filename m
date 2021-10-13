From: "Piper McCorkle" <contact@piperswe.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/27] release: build bootstrap-tools from scratch in hydra
Date: Wed, 13 Oct 2021 03:38:55 +0000
Message-ID: <141448.patch.90916b306012@nixpkgs.nixlore.dev>
In-Reply-To: <141448@nixpkgs.nixlore.dev>
References: <141448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141448/commits/90916b306012a14d62a57536cf67edf575be8c0e
X-GitHub-Login: piperswe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/release.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/release.nix b/pkgs/top-level/release.nix
index fca5d3760942..0381695400ec 100644
--- a/pkgs/top-level/release.nix
+++ b/pkgs/top-level/release.nix
@@ -12,7 +12,13 @@
 , officialRelease ? false
   # The platforms for which we build Nixpkgs.
 , supportedSystems ? [ "x86_64-linux" "x86_64-darwin" "aarch64-linux" ]
-, limitedSupportedSystems ? [ "i686-linux" ]
+  # The platforms for which we build bootstrap-tools but not Nixpkgs.
+, limitedSupportedSystems ? [
+  "i686-linux" "x86_64-unknown-linux-musl"
+  "aarch64-unknown-linux-musl" "armv5tel-linux" "armv6l-unknown-linux-musl" "armv6l-linux" "armv7l-linux"
+  "mipsel-linux"
+  "powerpc64le-linux"
+  "sparc64-linux"]
   # Strip most of attributes when evaluating to spare memory usage
 , scrubJobs ? true
   # Attributes passed to nixpkgs. Don't build packages marked as unfree.
@@ -161,8 +167,9 @@ let
         genAttrs systemsWithAnySupport
           (system: {
             inherit
-              (import ../stdenv/linux/make-bootstrap-tools.nix {
-                localSystem = { inherit system; };
+              (import ../stdenv/linux/scratch {
+                from = "x86_64-linux";
+                to = system;
               })
               dist test;
           })
