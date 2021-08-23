From: "Ryan Burns" <rtburns@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] musl-fts: use as fts library instead of netbsd.fts
Date: Mon, 23 Aug 2021 00:12:06 +0000
Message-ID: <135349.patch.78ccec60922f@nixpkgs.nixlore.dev>
In-Reply-To: <135349@nixpkgs.nixlore.dev>
References: <135349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135349/commits/78ccec60922f96cd7cd9faeaae58657d0ca27d33
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

netbsd.fts currently does not cross compile, so we switch to musl-fts
until this is resolved.
A number of other musl-focused distros use musl-fts for this purpose.

Also add setup hook to musl-fts to add -lfts flag which is implicit on
glibc, so it is a drop-in replacement.
---
 pkgs/os-specific/linux/musl-fts/default.nix | 2 ++
 pkgs/top-level/all-packages.nix             | 2 +-
 2 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/musl-fts/default.nix b/pkgs/os-specific/linux/musl-fts/default.nix
index cdb1cca47c6a..7318965eed7f 100644
--- a/pkgs/os-specific/linux/musl-fts/default.nix
+++ b/pkgs/os-specific/linux/musl-fts/default.nix
@@ -15,6 +15,8 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
+  setupHook = ../../bsd/netbsd/fts-setup-hook.sh;
+
   meta = with lib; {
     homepage = "https://github.com/void-linux/musl-fts";
     description = "An implementation of fts(3) for musl-libc";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9c67e1e90af0..26ff2c7862ed 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -32713,7 +32713,7 @@ with pkgs;
                       mount wall hostname more sysctl getconf
                       getent locale killall xxd watch;
 
-  fts = if stdenv.hostPlatform.isMusl then netbsd.fts else null;
+  fts = if stdenv.hostPlatform.isMusl then musl-fts else null;
 
   bsdSetupHook = makeSetupHook {
     name = "bsd-setup-hook";
