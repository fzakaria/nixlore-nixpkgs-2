From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] go: remove outdated seds
Date: Sun, 07 Aug 2022 21:57:17 +0000
Message-ID: <185604.patch.4e78c94f7dae@nixpkgs.nixlore.dev>
In-Reply-To: <185604@nixpkgs.nixlore.dev>
References: <185604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185604/commits/4e78c94f7dae6b48bfcd0386b2c4444f1923267b
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/go/1.18.nix | 5 -----
 pkgs/development/compilers/go/1.19.nix | 5 -----
 2 files changed, 10 deletions(-)

diff --git a/pkgs/development/compilers/go/1.18.nix b/pkgs/development/compilers/go/1.18.nix
index 9c95500c1917..f004b9308071 100644
--- a/pkgs/development/compilers/go/1.18.nix
+++ b/pkgs/development/compilers/go/1.18.nix
@@ -80,11 +80,6 @@ stdenv.mkDerivation rec {
     # prepend the nix path to the zoneinfo files but also leave the original value for static binaries
     # that run outside a nix server
     sed -i 's,\"/usr/share/zoneinfo/,"${tzdata}/share/zoneinfo/\"\,\n\t&,' src/time/zoneinfo_unix.go
-
-  '' + lib.optionalString stdenv.isDarwin ''
-    sed -i 's,strings.Contains(.*sysctl.*,true {,' src/cmd/dist/util.go
-
-    sed -i 's/unrecognized/unknown/' src/cmd/link/internal/ld/lib.go
   '';
 
   patches = [
diff --git a/pkgs/development/compilers/go/1.19.nix b/pkgs/development/compilers/go/1.19.nix
index 5248ef05826e..ca24592e93e3 100644
--- a/pkgs/development/compilers/go/1.19.nix
+++ b/pkgs/development/compilers/go/1.19.nix
@@ -80,11 +80,6 @@ stdenv.mkDerivation rec {
     # prepend the nix path to the zoneinfo files but also leave the original value for static binaries
     # that run outside a nix server
     sed -i 's,\"/usr/share/zoneinfo/,"${tzdata}/share/zoneinfo/\"\,\n\t&,' src/time/zoneinfo_unix.go
-
-  '' + lib.optionalString stdenv.isDarwin ''
-    sed -i 's,strings.Contains(.*sysctl.*,true {,' src/cmd/dist/util.go
-
-    sed -i 's/unrecognized/unknown/' src/cmd/link/internal/ld/lib.go
   '';
 
   patches = [
