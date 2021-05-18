From: "Andreas Rammhold" <andreas@rammhold.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Revert "libgcc: use glibc major and minor version but not the patch level"
Date: Tue, 18 May 2021 17:12:00 +0000
Message-ID: <123548.patch.990cc7fed60d@nixpkgs.nixlore.dev>
In-Reply-To: <123548@nixpkgs.nixlore.dev>
References: <123548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123548/commits/990cc7fed60d03985d8772e42c456c12a18a9595
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The fix is no longer required with the restored passthru version.

This reverts commit 6020fe250894e3589d517767d7691fe34f5f5a52.
---
 pkgs/development/libraries/gcc/libgcc/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/gcc/libgcc/default.nix b/pkgs/development/libraries/gcc/libgcc/default.nix
index f658106802b4..ab62fdf3fa20 100644
--- a/pkgs/development/libraries/gcc/libgcc/default.nix
+++ b/pkgs/development/libraries/gcc/libgcc/default.nix
@@ -129,8 +129,7 @@ stdenvNoLibs.mkDerivation rec {
 
     "--with-system-zlib"
   ] ++ lib.optional (stdenvNoLibs.hostPlatform.libc == "glibc")
-       # libgcc expects a glibc version of the format X.Y while we usually have a version X.Y-Z where Z is our patchlevel.
-       "--with-glibc-version=${builtins.head (builtins.split "-" glibc.version)}";
+       "--with-glibc-version=${glibc.version}";
 
   configurePlatforms = [ "build" "host" ];
   configureFlags = [
