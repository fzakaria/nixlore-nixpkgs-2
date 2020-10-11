From: "S. Nordin Abouzahra" <abouzahra.9@wright.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sndio: use multiple outputs
Date: Sun, 11 Oct 2020 02:19:00 +0000
Message-ID: <100197.patch.81d6c7531e97@nixpkgs.nixlore.dev>
In-Reply-To: <100197@nixpkgs.nixlore.dev>
References: <100197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100197/commits/81d6c7531e97485a2fa08e43569709d9edbbd294
X-GitHub-Login: S-NA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also add myself as a maintainer.
---
 pkgs/misc/sndio/default.nix | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/pkgs/misc/sndio/default.nix b/pkgs/misc/sndio/default.nix
index 46c505ed439c..777ee4eaadf7 100644
--- a/pkgs/misc/sndio/default.nix
+++ b/pkgs/misc/sndio/default.nix
@@ -7,6 +7,18 @@ stdenv.mkDerivation rec {
   buildInputs = stdenv.lib.optionals stdenv.isLinux [ alsaLib ]
     ++ stdenv.lib.optionals stdenv.isDarwin [ fixDarwinDylibNames ];
 
+  # out is required but empty, see issue #16182
+  outputs = [ "bin" "dev" "devman" "lib" "man" "out" ];
+
+  setOutputFlags = false;
+
+  configureFlags =
+    [ "--bindir=${placeholder "bin"}/bin"
+      "--includedir=${placeholder "dev"}/include"
+      "--libdir=${placeholder "lib"}/lib"
+      "--mandir=${placeholder "man"}/share/man"
+    ];
+
   src = fetchurl {
     url = "http://www.sndio.org/sndio-${version}.tar.gz";
     sha256 = "0ljmac0lnjn61admgbcwjfcr5fwccrsblx9rj9bys8wlhz8f796x";
@@ -16,7 +28,7 @@ stdenv.mkDerivation rec {
     homepage = "http://www.sndio.org";
     description = "Small audio and MIDI framework part of the OpenBSD project";
     license = licenses.isc;
-    maintainers = with maintainers; [ chiiruno ];
+    maintainers = with maintainers; [ chiiruno sna ];
     platforms = platforms.all;
   };
 }
