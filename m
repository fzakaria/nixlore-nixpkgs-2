From: "Christopher League" <league@contrapunctus.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] clips: 6.30 -> 6.31; supersedes and closes #109914
Date: Tue, 23 Feb 2021 16:10:28 +0000
Message-ID: <114132.patch.4236771feed9@nixpkgs.nixlore.dev>
In-Reply-To: <114132@nixpkgs.nixlore.dev>
References: <114132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114132/commits/4236771feed9ad00dab1fc123e69c902f5a1a995
X-GitHub-Login: league
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/clips/default.nix | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/interpreters/clips/default.nix b/pkgs/development/interpreters/clips/default.nix
index d38fb8279f0b..b67490f57c52 100644
--- a/pkgs/development/interpreters/clips/default.nix
+++ b/pkgs/development/interpreters/clips/default.nix
@@ -1,14 +1,16 @@
 { lib, stdenv, fetchurl }:
 
-stdenv.mkDerivation {
-  version = "6.30";
+stdenv.mkDerivation rec {
+  version = "6.31";
   pname = "clips";
-  src = fetchurl {
-    url = "mirror://sourceforge/clipsrules/CLIPS/6.30/clips_core_source_630.tar.Z";
-    sha256 = "1r0m59l3mk9cwzq3nmyr5qxrlkzp3njls4hfv8ml85dmqh7n3ysy";
+  src = let v = builtins.replaceStrings [ "." ] [ "" ] version;
+  in fetchurl {
+    url =
+      "mirror://sourceforge/clipsrules/CLIPS/${version}/clips_core_source_${v}.tar.gz";
+    sha256 = "165k0z7dsv04q432sanmw0jxmxwf56cnhsdfw5ffjqxd3lzkjnv6";
   };
   buildPhase = ''
-    make -C core -f ../makefiles/makefile.gcc
+    make -C core
   '';
   installPhase = ''
     install -D -t $out/bin core/clips
@@ -23,7 +25,7 @@ stdenv.mkDerivation {
       easier to implement and maintain than an algorithmic solution.
     '';
     license = licenses.publicDomain;
-    maintainers = [maintainers.league];
+    maintainers = [ maintainers.league ];
     platforms = platforms.linux;
   };
 }
