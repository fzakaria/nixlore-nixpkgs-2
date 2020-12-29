From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixUnstable: disable doc generation in cross
Date: Tue, 29 Dec 2020 21:32:43 +0000
Message-ID: <107909.patch.85f43b1834bc@nixpkgs.nixlore.dev>
In-Reply-To: <107909@nixpkgs.nixlore.dev>
References: <107909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107909/commits/85f43b1834bc347a3220b183c672ed5a898da465
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortuantely, nix 2.4+ relies on running the built nix executable to
generate documentation. We can’t do that when cross-compiling, so we
need to skip that step for now. In the future, an emulator could be
used to run the built Nix binary.

Fixes #106415
---
 pkgs/tools/package-management/nix/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
index dd609bb69465..ff0ac14eaf08 100644
--- a/pkgs/tools/package-management/nix/default.nix
+++ b/pkgs/tools/package-management/nix/default.nix
@@ -37,7 +37,7 @@ common =
 
       VERSION_SUFFIX = suffix;
 
-      outputs = [ "out" "dev" "man" "doc" ];
+      outputs = [ "out" "dev" ] ++ lib.optionals (!(is24 && stdenv.hostPlatform != stdenv.buildPlatform)) [ "man" "doc" ];
 
       nativeBuildInputs =
         [ pkgconfig ]
@@ -54,7 +54,7 @@ common =
           brotli boost editline
         ]
         ++ lib.optional (stdenv.isLinux || stdenv.isDarwin) libsodium
-        ++ lib.optionals is24 [ libarchive gmock ]
+        ++ lib.optionals is24 [ libarchive gmock lowdown ]
         ++ lib.optional withLibseccomp libseccomp
         ++ lib.optional withAWS
             ((aws-sdk-cpp.override {
@@ -122,7 +122,8 @@ common =
             stdenv.hostPlatform != stdenv.buildPlatform && stdenv.hostPlatform ? nix && stdenv.hostPlatform.nix ? system
         ) ''--with-system=${stdenv.hostPlatform.nix.system}''
            # RISC-V support in progress https://github.com/seccomp/libseccomp/pull/50
-        ++ lib.optional (!withLibseccomp) "--disable-seccomp-sandboxing";
+        ++ lib.optional (!withLibseccomp) "--disable-seccomp-sandboxing"
+        ++ lib.optional (is24 && stdenv.hostPlatform != stdenv.buildPlatform) "--disable-doc-gen";
 
       makeFlags = [ "profiledir=$(out)/etc/profile.d" ]
         ++ lib.optional (stdenv.hostPlatform != stdenv.buildPlatform) "PRECOMPILE_HEADERS=0";
