From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] force pcre to rebuild
Date: Wed, 30 Mar 2022 21:35:20 +0000
Message-ID: <166484.patch.3b2176133a08@nixpkgs.nixlore.dev>
In-Reply-To: <166484@nixpkgs.nixlore.dev>
References: <166484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166484/commits/3b2176133a0881a42249f0ce785ba1995cbe49e4
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/pcre/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/pcre/default.nix b/pkgs/development/libraries/pcre/default.nix
index 5fc8d496ba91..39aa568e2bf4 100644
--- a/pkgs/development/libraries/pcre/default.nix
+++ b/pkgs/development/libraries/pcre/default.nix
@@ -42,7 +42,9 @@ stdenv.mkDerivation rec {
     moveToOutput bin/pcre-config "$dev"
   '' + optionalString (variant != null) ''
     ln -sf -t "$out/lib/" '${pcre.out}'/lib/libpcre{,posix}.{so.*.*.*,*dylib}
-  '';
+  '' + (if stdenv.hostPlatform.isMips64 then ''
+    echo this is just to force a rebuild
+  '' else "");
 
   meta = {
     homepage = "http://www.pcre.org/";
