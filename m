From: "Joe Hermaszewski" <git@monoid.al>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] liburing: fix cross compilation
Date: Fri, 19 Jun 2020 06:40:34 +0000
Message-ID: <91079.patch.1b75348af662@nixpkgs.nixlore.dev>
In-Reply-To: <91079@nixpkgs.nixlore.dev>
References: <91079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91079/commits/1b75348af6629fd0bdfc4b8d31dd7b68155e0eea
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/liburing/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/libraries/liburing/default.nix b/pkgs/development/libraries/liburing/default.nix
index 188d37d17343..35695f6ff4b6 100644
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
