From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] besu: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 22:33:23 +0000
Message-ID: <601560.patch.7c3a25eead56@nixpkgs.nixlore.dev>
In-Reply-To: <601560@nixpkgs.nixlore.dev>
References: <601560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601560/commits/7c3a25eead5616438bc37a7f981367ed11a3dc85
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212223323.Q5xoBMEuebwpRus_ki7pU6OkVUaw_vCQuRWYYRDoA9I@z>

---
 pkgs/by-name/be/besu/package.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/be/besu/package.nix b/pkgs/by-name/be/besu/package.nix
index 140348fdd1b0..58fd0b8593ed 100644
--- a/pkgs/by-name/be/besu/package.nix
+++ b/pkgs/by-name/be/besu/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  bashNonInteractive,
   makeWrapper,
   jemalloc,
   jre,
@@ -18,7 +19,13 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "sha256-CC24z0+2dSeqDddX5dJUs7SX9QJ8Iyh/nAp0pqdDvwg=";
   };
 
-  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [ jemalloc ];
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  buildInputs = [
+    bashNonInteractive # Shebangs of besu, besu-untuned and evmtool
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [ jemalloc ];
   nativeBuildInputs = [ makeWrapper ];
 
   installPhase = ''
@@ -30,7 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
       --set JAVA_HOME "${jre}" \
       --suffix ${
         if stdenv.hostPlatform.isDarwin then "DYLD_LIBRARY_PATH" else "LD_LIBRARY_PATH"
-      } : ${lib.makeLibraryPath finalAttrs.buildInputs}
+      } : ${lib.makeLibraryPath (lib.optional stdenv.hostPlatform.isLinux jemalloc)}
   '';
 
   passthru.tests = {
