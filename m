From: "xbreak" <xbreak@alphaware.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cfitsio: Make configureFlags a list
Date: Sun, 14 Feb 2021 10:35:50 +0000
Message-ID: <113104.patch.9fddecb5003d@nixpkgs.nixlore.dev>
In-Reply-To: <113104@nixpkgs.nixlore.dev>
References: <113104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113104/commits/9fddecb5003d31c64974902bc2c0e1e9ab12809a
X-GitHub-Login: xbreak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a2c3335cd360a36eae2109dac7caca7d9a68d395)
---
 pkgs/development/libraries/cfitsio/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/cfitsio/default.nix b/pkgs/development/libraries/cfitsio/default.nix
index 39adeaefea49..60d6ef11b069 100644
--- a/pkgs/development/libraries/cfitsio/default.nix
+++ b/pkgs/development/libraries/cfitsio/default.nix
@@ -12,7 +12,7 @@ stdenv.mkDerivation rec {
 
   patches = [ ./darwin-rpath-universal.patch ];
 
-  configureFlags = "--with-bzip2=${bzip2.out}";
+  configureFlags = [ "--with-bzip2=${bzip2.out}" ];
 
   hardeningDisable = [ "format" ];
 
