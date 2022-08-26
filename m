From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] make-bootstrap-tools.nix: bootstrapTools: refactor for readability
Date: Fri, 26 Aug 2022 00:04:54 +0000
Message-ID: <188337.patch.7733edcca5b6@nixpkgs.nixlore.dev>
In-Reply-To: <188337@nixpkgs.nixlore.dev>
References: <188337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188337/commits/7733edcca5b6a26aba8a27f2b536f2383ec9cd74
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/linux/make-bootstrap-tools.nix | 23 ++++++++--------------
 1 file changed, 8 insertions(+), 15 deletions(-)

diff --git a/pkgs/stdenv/linux/make-bootstrap-tools.nix b/pkgs/stdenv/linux/make-bootstrap-tools.nix
index c6112766781e..4cad6a36eb40 100644
--- a/pkgs/stdenv/linux/make-bootstrap-tools.nix
+++ b/pkgs/stdenv/linux/make-bootstrap-tools.nix
@@ -230,25 +230,18 @@ in with pkgs; rec {
   };
 
   bootstrapTools =
-    let extraAttrs = lib.optionalAttrs
-      config.contentAddressedByDefault
-      {
+    import ({
+      glibc = ./bootstrap-tools;
+      musl  = ./bootstrap-tools-musl;
+    }.${stdenv.hostPlatform.libc} or (throw "unsupported libc")) ({
+      inherit bootstrapFiles;
+      inherit (stdenv.buildPlatform) system;
+      extraAttrs = lib.optionalAttrs config.contentAddressedByDefault {
         __contentAddressed = true;
         outputHashAlgo = "sha256";
         outputHashMode = "recursive";
       };
-    in
-    if (stdenv.hostPlatform.libc == "glibc") then
-    import ./bootstrap-tools {
-      inherit (stdenv.buildPlatform) system; # Used to determine where to build
-      inherit bootstrapFiles extraAttrs;
-    }
-    else if (stdenv.hostPlatform.libc == "musl") then
-    import ./bootstrap-tools-musl {
-      inherit (stdenv.buildPlatform) system; # Used to determine where to build
-      inherit bootstrapFiles extraAttrs;
-    }
-    else throw "unsupported libc";
+    });
 
   test = derivation {
     name = "test-bootstrap-tools";
