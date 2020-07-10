From: "Joe Hermaszewski" <git@monoid.al>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] liburing: fix cross compilation
Date: Fri, 10 Jul 2020 18:18:23 +0000
Message-ID: <92887.patch.bba72eb24432@nixpkgs.nixlore.dev>
In-Reply-To: <92887@nixpkgs.nixlore.dev>
References: <92887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92887/commits/bba72eb244327ac4fa27d9adeaee71d9b3208753
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/liburing/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/libraries/liburing/default.nix b/pkgs/development/libraries/liburing/default.nix
index 519023bb27e1..fbc98cdf89cf 100644
--- a/pkgs/development/libraries/liburing/default.nix
+++ b/pkgs/development/libraries/liburing/default.nix
@@ -17,12 +17,15 @@ stdenv.mkDerivation rec {
 
   outputs = [ "out" "lib" "dev" "man" ];
 
+  # Don't use the default configure phase because ./configure isn't
+  # an autoconf script.
   configurePhase = ''
     ./configure \
       --prefix=$out \
       --includedir=$dev/include \
       --libdir=$lib/lib \
       --mandir=$man/share/man \
+      --cc=${stdenv.cc.targetPrefix}cc
   '';
 
   # Copy the examples into $out.
