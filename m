From: "David Lahm" <david@klinger-lahm.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] ucblogo: use fetchFromGitHub, should work in restricted mode now.
Date: Tue, 06 Dec 2022 07:59:59 +0000
Message-ID: <204748.patch.67814e545ae9@nixpkgs.nixlore.dev>
In-Reply-To: <204748@nixpkgs.nixlore.dev>
References: <204748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204748/commits/67814e545ae9b365668adbc3031047867156d02e
X-GitHub-Login: hllizi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/ucblogo/default.nix          | 56 +++++++++----------
 1 file changed, 28 insertions(+), 28 deletions(-)

diff --git a/pkgs/development/interpreters/ucblogo/default.nix b/pkgs/development/interpreters/ucblogo/default.nix
index 17150612cd07..222300df8b1b 100644
--- a/pkgs/development/interpreters/ucblogo/default.nix
+++ b/pkgs/development/interpreters/ucblogo/default.nix
@@ -1,39 +1,39 @@
-{
-        wxGTK32
-,       wrapGAppsHook
-,       autoreconfHook
-,       autoconf-archive
-,       texinfo
-,       tetex
-,       stdenv
-,       fetchFromGitHub
-,       gtk3
-,       lib
+{ wxGTK32
+, wrapGAppsHook
+, autoreconfHook
+, autoconf-archive
+, texinfo
+, tetex
+, stdenv
+, fetchFromGitHub
+, gtk3
+, lib
 }:
 stdenv.mkDerivation {
   pname = "ucblogo";
   version = "6.2.2";
-  src = builtins.fetchgit {
+  src = fetchFromGitHub {
     rev = "0ba6ad1629f94a89f98e2bf884c1388c6ee78b6d";
-    ref = "master";
-    url = "https://github.com/jrincayc/ucblogo-code.git";
+    sha256 = "FyyNUUQ0cc6ZVcIzZPctMBws1uWSnWKvYJTN0BOL/28=";
+    owner = "jrincayc";
+    repo = "ucblogo-code";
   };
   nativeBuildInputs = [
-        autoreconfHook
-        texinfo
-        tetex
-        autoconf-archive
+    autoreconfHook
+    texinfo
+    tetex
+    autoconf-archive
   ];
   buildInputs = [
-        gtk3
-        wxGTK32
-        wrapGAppsHook
-      ];
+    gtk3
+    wxGTK32
+    wrapGAppsHook
+  ];
   meta = with lib; {
-      description = "Berkeley Logo interpreter";
-      maintainers = with maintainers; [hllizi];
-      license = lib.licenses.gpl3 ;
-      platforms = lib.platforms.linux;
-      homepage = "https://people.eecs.berkeley.edu/~bh/logo.html";
-    };
+    description = "Berkeley Logo interpreter";
+    maintainers = with maintainers; [ hllizi ];
+    license = lib.licenses.gpl3;
+    platforms = lib.platforms.linux;
+    homepage = "https://people.eecs.berkeley.edu/~bh/logo.html";
+  };
 }
