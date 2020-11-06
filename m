From: "Alexander Sosedkin" <monk@unboiled.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnumake: --disable-posix-spawn
Date: Fri, 06 Nov 2020 22:10:11 +0000
Message-ID: <103041.patch.c607b05ad1eb@nixpkgs.nixlore.dev>
In-Reply-To: <103041@nixpkgs.nixlore.dev>
References: <103041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103041/commits/c607b05ad1eb22f05265afb0e49e85d540478e22
X-GitHub-Login: t184256
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disable use of posix_spawn breaking on-device builds in Nix-on-Droid,
which currently piggy-backs on regular aarch64 nixpkgs builds.
https://discourse.nixos.org/t/9875

I understand this is a long shot, and generally not a very sane request,
but I'm desperate for options, and maybe it isn't that bad after all.
---
 pkgs/development/tools/build-managers/gnumake/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/build-managers/gnumake/default.nix b/pkgs/development/tools/build-managers/gnumake/default.nix
index f01f38ecd233..527a38281f0e 100644
--- a/pkgs/development/tools/build-managers/gnumake/default.nix
+++ b/pkgs/development/tools/build-managers/gnumake/default.nix
@@ -33,7 +33,12 @@ stdenv.mkDerivation {
     # a second. So, tell Make to ignore nanoseconds in mtime here by
     # overriding the autoconf test for the struct.
     # See https://github.com/NixOS/nixpkgs/issues/51221 for discussion.
-    ++ stdenv.lib.optional stdenv.isDarwin "ac_cv_struct_st_mtim_nsec=no";
+    ++ stdenv.lib.optional stdenv.isDarwin "ac_cv_struct_st_mtim_nsec=no"
+
+    # Disable use of posix_spawn breaking on-device builds in Nix-on-Droid,
+    # which currently piggy-backs on regular aarch64 nixpkgs builds.
+    # https://discourse.nixos.org/t/9875
+    ++ [ "--disable-posix-spawn" ];
 
   outputs = [ "out" "man" "info" ];
 
