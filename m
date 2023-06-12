From: =?utf-8?q?Niklas_Hamb=C3=BCchen?= <mail@nh2.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] bzip2: Add `enableStatic`. See #61575
Date: Mon, 12 Jun 2023 23:59:09 +0000
Message-ID: <237449.patch.8803012ed49a@nixpkgs.nixlore.dev>
In-Reply-To: <237449@nixpkgs.nixlore.dev>
References: <237449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237449/commits/8803012ed49ad7cb1dbfd05835963e987e9b52ea
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/darwin/make-bootstrap-tools.nix | 2 +-
 pkgs/tools/compression/bzip2/default.nix    | 8 ++++++--
 2 files changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/stdenv/darwin/make-bootstrap-tools.nix b/pkgs/stdenv/darwin/make-bootstrap-tools.nix
index 9c580447a6f4..b834480902e4 100644
--- a/pkgs/stdenv/darwin/make-bootstrap-tools.nix
+++ b/pkgs/stdenv/darwin/make-bootstrap-tools.nix
@@ -29,7 +29,7 @@ in rec {
   cctools_ = darwin.cctools;
 
   # Avoid debugging larger changes for now.
-  bzip2_ = bzip2.override (args: { linkStatic = true; });
+  bzip2_ = bzip2.override (args: { enableStatic = true; disableShared = true; });
 
   # Avoid messing with libkrb5 and libnghttp2.
   curl_ = curlMinimal.override (args: { gssSupport = false; http2Support = false; });
diff --git a/pkgs/tools/compression/bzip2/default.nix b/pkgs/tools/compression/bzip2/default.nix
index be456cf59442..8a73d2f4c2ac 100644
--- a/pkgs/tools/compression/bzip2/default.nix
+++ b/pkgs/tools/compression/bzip2/default.nix
@@ -1,5 +1,6 @@
 { lib, stdenv, fetchurl
-, linkStatic ? with stdenv.hostPlatform; isStatic || isCygwin
+, enableStatic ? with stdenv.hostPlatform; isStatic || isCygwin
+, disableShared ? false
 , autoreconfHook
 , testers
 }:
@@ -48,7 +49,10 @@ in {
   outputs = [ "bin" "dev" "out" "man" ];
 
   configureFlags =
-    lib.optionals linkStatic [ "--enable-static" "--disable-shared" ];
+    lib.optional enableStatic "--enable-static" ++
+    lib.optional disableShared "--disable-shared";
+
+  dontDisableStatic = if enableStatic then true else null; # null to not cause rebuild vs historic versions that didn't have the attribute at all
 
   enableParallelBuilding = true;
 
