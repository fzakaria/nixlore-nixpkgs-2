From: "Bruce Toll" <4109762+tollb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fossil: 2.15.1 -> 2.16
Date: Wed, 25 Aug 2021 22:30:54 +0000
Message-ID: <135710.patch.b7127a426079@nixpkgs.nixlore.dev>
In-Reply-To: <135710@nixpkgs.nixlore.dev>
References: <135710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135710/commits/b7127a42607977179b99d0d8fd9c473a4deedb26
X-GitHub-Login: tollb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes: CVE-2021-36377
fixes: #132117

Update source url to match upstream.

Use fetchzip instead of fetchurl to protect against potential changes
in the src sha256; upstream now generates the src tar.gz dynamically.

Update to use embedded version of sqlite, as fossil 2.16 requires a
deserialize feature missing in current nixpkgs master. Using the
embedded sqlite fixes this issue now and should prevent future
recurrence.
---
 .../version-management/fossil/default.nix      | 18 ++++++++----------
 1 file changed, 8 insertions(+), 10 deletions(-)

diff --git a/pkgs/applications/version-management/fossil/default.nix b/pkgs/applications/version-management/fossil/default.nix
index 6b445446d5b5..df6c40d38a6d 100644
--- a/pkgs/applications/version-management/fossil/default.nix
+++ b/pkgs/applications/version-management/fossil/default.nix
@@ -2,11 +2,10 @@
 , installShellFiles
 , tcl
 , libiconv
-, fetchurl
+, fetchzip
 , zlib
 , openssl
 , readline
-, sqlite
 , ed
 , which
 , tcllib
@@ -15,25 +14,24 @@
 
 stdenv.mkDerivation rec {
   pname = "fossil";
-  version = "2.15.1";
+  version = "2.16";
 
-  src = fetchurl {
-    url = "https://www.fossil-scm.org/index.html/uv/fossil-src-${version}.tar.gz";
-    name = "${pname}-${version}.tar.gz";
-    sha256 = "sha256-gNJ5I8ZjsqLHEPiujNVJhi4E+MBChXBidMNK48jKF9E=";
+  src = fetchzip {
+    url = "https://fossil-scm.org/home/tarball/version-${version}/fossil-${version}.tar.gz";
+    sha256 = "0jxnc3zkza3mc40sb6q0f8bfl2wpxhcmdgr5kv56sbryf8xn2dhr";
+    name = "${pname}-${version}-src";
   };
 
   nativeBuildInputs = [ installShellFiles tcl tcllib ];
 
-  buildInputs = [ zlib openssl readline sqlite which ed ]
+  buildInputs = [ zlib openssl readline which ed ]
     ++ lib.optional stdenv.isDarwin libiconv;
 
   enableParallelBuilding = true;
 
   doCheck = stdenv.hostPlatform == stdenv.buildPlatform;
 
-  configureFlags = [ "--disable-internal-sqlite" ]
-    ++ lib.optional withJson "--json";
+  configureFlags = lib.optional withJson "--json";
 
   preBuild = ''
     export USER=nonexistent-but-specified-user
