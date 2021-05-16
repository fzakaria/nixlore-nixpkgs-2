From: "Andreas Rammhold" <andreas@rammhold.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libgcc: use glibc major and minor version but not the patch level
Date: Sun, 16 May 2021 22:43:10 +0000
Message-ID: <123297.patch.f28eea485d96@nixpkgs.nixlore.dev>
In-Reply-To: <123297@nixpkgs.nixlore.dev>
References: <123297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123297/commits/f28eea485d9685d9ca74429ae23e95d830b7d759
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libgcc requires the version scheme X.Y whilst our glibc version
attribute usually is X.Y-Z where Z is our patchlevel.
---
 pkgs/development/libraries/gcc/libgcc/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/gcc/libgcc/default.nix b/pkgs/development/libraries/gcc/libgcc/default.nix
index ab62fdf3fa20..f658106802b4 100644
--- a/pkgs/development/libraries/gcc/libgcc/default.nix
+++ b/pkgs/development/libraries/gcc/libgcc/default.nix
@@ -129,7 +129,8 @@ stdenvNoLibs.mkDerivation rec {
 
     "--with-system-zlib"
   ] ++ lib.optional (stdenvNoLibs.hostPlatform.libc == "glibc")
-       "--with-glibc-version=${glibc.version}";
+       # libgcc expects a glibc version of the format X.Y while we usually have a version X.Y-Z where Z is our patchlevel.
+       "--with-glibc-version=${builtins.head (builtins.split "-" glibc.version)}";
 
   configurePlatforms = [ "build" "host" ];
   configureFlags = [
