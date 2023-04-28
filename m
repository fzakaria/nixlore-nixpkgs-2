From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] perl-cross: c8760457 -> 1.4.1
Date: Fri, 28 Apr 2023 15:10:59 +0000
Message-ID: <228745.patch.4c01177e8423@nixpkgs.nixlore.dev>
In-Reply-To: <228745@nixpkgs.nixlore.dev>
References: <228745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228745/commits/4c01177e8423875d4d5853017200b986c42e104f
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/perl/intepreter.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/perl/intepreter.nix b/pkgs/development/interpreters/perl/intepreter.nix
index 70a0914b70a9..5881634cc517 100644
--- a/pkgs/development/interpreters/perl/intepreter.nix
+++ b/pkgs/development/interpreters/perl/intepreter.nix
@@ -232,14 +232,14 @@ stdenv.mkDerivation (rec {
     priority = 6; # in `buildEnv' (including the one inside `perl.withPackages') the library files will have priority over files in `perl`
   };
 } // lib.optionalAttrs (stdenv.buildPlatform != stdenv.hostPlatform) rec {
-  crossVersion = "c876045741f5159318085d2737b0090f35a842ca"; # June 5, 2022
+  crossVersion = "1.4.1"; # Apr 25, 2023
 
   perl-cross-src = fetchFromGitHub {
     name = "perl-cross-unstable-${crossVersion}";
     owner = "arsv";
     repo = "perl-cross";
     rev = crossVersion;
-    sha256 = "sha256-m9UCoTQgXBxSgk9Q1Zv6wl3Qnd0aZm/jEPXkcMKti8U=";
+    sha256 = "sha256-QF4/bs8unsloJGosTsQi6ZCzhNebaRg+iFMscerenms=";
   };
 
   depsBuildBuild = [ buildPackages.stdenv.cc makeWrapper ];
