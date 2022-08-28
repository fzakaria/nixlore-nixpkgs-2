From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apacheHttpdPackages.mod_wsgi: add patch for CVE-2022-2255
Date: Sun, 28 Aug 2022 15:24:35 +0000
Message-ID: <188643.patch.7d777d4dc4ef@nixpkgs.nixlore.dev>
In-Reply-To: <188643@nixpkgs.nixlore.dev>
References: <188643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188643/commits/7d777d4dc4ef2006954c74ad6d4dbe94a82489ea
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../servers/http/apache-modules/mod_wsgi/default.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/http/apache-modules/mod_wsgi/default.nix b/pkgs/servers/http/apache-modules/mod_wsgi/default.nix
index 945f34ac9161..e243bbb8abd2 100644
--- a/pkgs/servers/http/apache-modules/mod_wsgi/default.nix
+++ b/pkgs/servers/http/apache-modules/mod_wsgi/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchFromGitHub, apacheHttpd, python, ncurses }:
+{ lib, stdenv, fetchFromGitHub, apacheHttpd, python, ncurses, fetchpatch }:
 
 stdenv.mkDerivation rec {
   pname = "mod_wsgi";
@@ -11,9 +11,17 @@ stdenv.mkDerivation rec {
     hash = "sha256-gaWA6m4ENYtm88hCaoqrcIooA0TBI7Kj6fU6pPShoo4=";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "CVE-2022-2255.patch";
+      url = "https://github.com/GrahamDumpleton/mod_wsgi/commit/af3c0c2736bc0b0b01fa0f0aad3c904b7fa9c751.patch";
+      sha256 = "sha256-5gW0E/Ojm/T6aZLuw6BdYwfWN4wHAD7/zz1qjs8DbE4=";
+    })
+  ];
+
   buildInputs = [ apacheHttpd python ncurses ];
 
-  patchPhase = ''
+  postPatch = ''
     sed -r -i -e "s|^LIBEXECDIR=.*$|LIBEXECDIR=$out/modules|" \
       ${if stdenv.isDarwin then "-e 's|/usr/bin/lipo|lipo|'" else ""} \
       configure
