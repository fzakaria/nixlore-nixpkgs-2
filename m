From: "Audrey Dutcher" <rhelmot@emotionlabs.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 077/100] perl: aggressively disable use of crypt.h during freebsd cross
Date: Tue, 12 Sep 2023 18:30:08 +0000
Message-ID: <254801.patch.915fac715ec4@nixpkgs.nixlore.dev>
In-Reply-To: <254801@nixpkgs.nixlore.dev>
References: <254801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254801/commits/915fac715ec47855db3e8880d574e278dedb119c
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/perl/intepreter.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/interpreters/perl/intepreter.nix b/pkgs/development/interpreters/perl/intepreter.nix
index 8861a0ed0456..3961fd4b6851 100644
--- a/pkgs/development/interpreters/perl/intepreter.nix
+++ b/pkgs/development/interpreters/perl/intepreter.nix
@@ -252,6 +252,10 @@ stdenv.mkDerivation (rec {
     unpackFile ${perl-cross-src}
     chmod -R u+w ${perl-cross-src.name}
     cp -R ${perl-cross-src.name}/* perl-${version}/
+  '' + lib.optionalString (stdenv.hostPlatform.isFreeBSD && crossCompiling) ''
+    sed -E -i -e "s/crypt.h/unistd.h/g" $(find perl-${version} -type f -name '*.c')
+    sed -E -i -e "s/crypt.h/unistd.h/g" $(find perl-${version} -type f -name '*.h')
+    sed -E -i -e "s/crypt.h/unistd.h/g" $(find perl-${version} -type f -name '*.sh')
   '';
 
   configurePlatforms = [ "build" "host" "target" ];
