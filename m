From: "Nima" <nmv@fb.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] librepo: Build with zchunk support on darwin
Date: Wed, 30 Dec 2020 06:14:32 +0000
Message-ID: <107943.patch.f1131672f497@nixpkgs.nixlore.dev>
In-Reply-To: <107943@nixpkgs.nixlore.dev>
References: <107943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107943/commits/f1131672f497d436dec2206edce36e9a8d0da643
X-GitHub-Login: nima2007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that zchunk builds on darwin, we can enable it when building librepo.
---
 pkgs/tools/package-management/librepo/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/package-management/librepo/default.nix b/pkgs/tools/package-management/librepo/default.nix
index f636560844b2..9360fdaf3840 100644
--- a/pkgs/tools/package-management/librepo/default.nix
+++ b/pkgs/tools/package-management/librepo/default.nix
@@ -38,9 +38,8 @@ stdenv.mkDerivation rec {
     curl
     check
     gpgme
-  ]
-  # zchunk currently has issues compiling in darwin, fine in linux
-  ++ stdenv.lib.optional stdenv.isLinux zchunk;
+    zchunk
+  ];
 
   # librepo/fastestmirror.h includes curl/curl.h, and pkg-config specfile refers to others in here
   propagatedBuildInputs = [
@@ -51,7 +50,7 @@ stdenv.mkDerivation rec {
 
   cmakeFlags = [
     "-DPYTHON_DESIRED=${stdenv.lib.substring 0 1 python.pythonVersion}"
-  ] ++ stdenv.lib.optional stdenv.isDarwin "-DWITH_ZCHUNK=OFF";
+  ];
 
   postFixup = ''
     moveToOutput "lib/${python.libPrefix}" "$py"
