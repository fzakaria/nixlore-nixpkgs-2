From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] postgresql: support JIT
Date: Wed, 15 Dec 2021 06:56:26 +0000
Message-ID: <150801.patch.0b4b98fe57a4@nixpkgs.nixlore.dev>
In-Reply-To: <150801@nixpkgs.nixlore.dev>
References: <150801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150801/commits/0b4b98fe57a45c3da1f6d6f70074d37a213e061d
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disable it by default because of closure size, and to avoid surprise
negative performance changes in production (were observed with very
large and complex queries due to compilation time).

See also dcd94557fc697d6cc9234a247bddfe43f91ae674 for a great
explanation on how JIT interacts with packaging and closure size.
---
 pkgs/servers/sql/postgresql/default.nix | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/default.nix b/pkgs/servers/sql/postgresql/default.nix
index e9bbe8cafc5a..28c4eb9f0f56 100644
--- a/pkgs/servers/sql/postgresql/default.nix
+++ b/pkgs/servers/sql/postgresql/default.nix
@@ -9,6 +9,8 @@ let
       # This is important to obtain a version of `libpq` that does not depend on systemd.
       , enableSystemd ? (lib.versionAtLeast version "9.6" && !stdenv.isDarwin)
       , gssSupport ? with stdenv.hostPlatform; !isWindows && !isStatic, libkrb5
+      # Disable to avoid depending on LLVM and Clang by default.
+      , jitSupport ? false, llvm, clang
 
       # for postgreql.pkgs
       , self, newScope, buildEnv
@@ -19,11 +21,15 @@ let
       # for tests
       nixosTests, thisAttr
     }:
+
   let
     atLeast = lib.versionAtLeast version;
     icuEnabled = atLeast "10";
     lz4Enabled = atLeast "14";
-    this = stdenv.mkDerivation rec {
+  in
+    assert jitSupport -> atLeast "11";
+
+    let this = stdenv.mkDerivation rec {
       pname = "postgresql";
       inherit version;
 
@@ -43,7 +49,8 @@ let
         ++ lib.optionals lz4Enabled [ lz4 ]
         ++ lib.optionals enableSystemd [ systemd ]
         ++ lib.optionals gssSupport [ libkrb5 ]
-        ++ lib.optionals (!stdenv.isDarwin) [ libossp_uuid ];
+        ++ lib.optionals (!stdenv.isDarwin) [ libossp_uuid ]
+        ++ lib.optionals jitSupport [ llvm clang ];
 
       nativeBuildInputs = [ makeWrapper ] ++ lib.optionals icuEnabled [ pkg-config ];
 
@@ -70,7 +77,8 @@ let
       ] ++ lib.optionals icuEnabled [ "--with-icu" ]
         ++ lib.optionals lz4Enabled [ "--with-lz4" ]
         ++ lib.optionals gssSupport [ "--with-gssapi" ]
-        ++ lib.optionals stdenv.hostPlatform.isRiscV [ "--disable-spinlocks" ];
+        ++ lib.optionals stdenv.hostPlatform.isRiscV [ "--disable-spinlocks" ]
+        ++ lib.optionals jitSupport [ "--with-llvm" ];
 
       patches =
         [ (if atLeast "9.4" then ./patches/disable-resolve_symlinks-94.patch else ./patches/disable-resolve_symlinks.patch)
