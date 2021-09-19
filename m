From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] daemonize: switch to fetchFromGitHub
Date: Sun, 19 Sep 2021 21:01:43 +0000
Message-ID: <138573.patch.11031d1c0c71@nixpkgs.nixlore.dev>
In-Reply-To: <138573@nixpkgs.nixlore.dev>
References: <138573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138573/commits/11031d1c0c716fe6927af41a048511884d453f81
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/daemonize/default.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/tools/system/daemonize/default.nix b/pkgs/tools/system/daemonize/default.nix
index b79da1986d73..b3cf2a4356f6 100644
--- a/pkgs/tools/system/daemonize/default.nix
+++ b/pkgs/tools/system/daemonize/default.nix
@@ -1,18 +1,20 @@
-{ lib, stdenv, fetchurl }:
+{ lib, stdenv, fetchFromGitHub }:
 
 stdenv.mkDerivation rec {
   pname = "daemonize";
   version = "1.7.8";
 
-  src = fetchurl {
-    url    = "https://github.com/bmc/daemonize/archive/release-${version}.tar.gz";
-    sha256 = "0q2c3i3si3k7wfhl6fyckkmkc81yp67pz52p3ggis79p4nczri10";
+  src = fetchFromGitHub {
+    owner = "bmc";
+    repo = "daemonize";
+    rev = "release-${version}";
+    sha256 = "1e6LZXf/lK7sB2CbXwOg7LOi0Q8IBQNAa4d7rX0Ej3A=";
   };
 
   meta = with lib; {
     description = "Runs a command as a Unix daemon";
-    homepage    = "http://software.clapper.org/daemonize/";
-    license     = licenses.bsd3;
+    homepage = "http://software.clapper.org/daemonize/";
+    license = licenses.bsd3;
     platforms = with platforms; linux ++ freebsd ++ darwin;
   };
 }
