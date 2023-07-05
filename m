From: "OPNA2608" <christoph.neidahl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] milkytracker: Mark Darwin broken
Date: Wed, 05 Jul 2023 11:27:00 +0000
Message-ID: <241669.patch.07519ad40e6d@nixpkgs.nixlore.dev>
In-Reply-To: <241669@nixpkgs.nixlore.dev>
References: <241669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241669/commits/07519ad40e6dacef79a2812686776303997d6ef4
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Only thing that doesn't build are some resource files which require Xcode for ibtool.
I don't have it, and Ofborg seemingly doesn't have it either, so I can't get it to build.
---
 .../applications/audio/milkytracker/default.nix | 17 ++---------------
 1 file changed, 2 insertions(+), 15 deletions(-)

diff --git a/pkgs/applications/audio/milkytracker/default.nix b/pkgs/applications/audio/milkytracker/default.nix
index dbebfda2d497..a80c7d1d95c8 100644
--- a/pkgs/applications/audio/milkytracker/default.nix
+++ b/pkgs/applications/audio/milkytracker/default.nix
@@ -47,19 +47,6 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
   ];
 
-  # Requires `ibtool`, but the version in `xib2nib` is not capable of
-  # building these apps. Build them using `ibtool` from Xcode, but don't allow any other binaries
-  # into the sandbox. Note that the CLT are not supported because `ibtool` requires Xcode.
-  sandboxProfile = lib.optionalString stdenv.isDarwin ''
-    (allow process-exec
-      (literal "/usr/bin/ibtool")
-      (regex "/Xcode.app/Contents/Developer/usr/bin/ibtool")
-      (regex "/Xcode.app/Contents/Developer/usr/bin/xcodebuild"))
-    (allow file-read*)
-    (deny file-read* (subpath "/usr/local") (with no-log))
-    (allow file-write* (subpath "/private/var/folders"))
-  '';
-
   buildInputs = [
     lhasa
     libjack2
@@ -79,8 +66,6 @@ stdenv.mkDerivation (finalAttrs: {
   cmakeFlags = [
     # Somehow this does not get set automatically
     "-DSDL2MAIN_LIBRARY=${SDL2}/lib/libSDL2${stdenv.hostPlatform.extensions.sharedLibrary}"
-  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    "-DIBTOOL=/usr/bin/ibtool"
   ];
 
   postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
@@ -98,6 +83,8 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://milkytracker.org/";
     license = licenses.gpl3Plus;
     platforms = platforms.unix;
+    # ibtool -> real Xcode -> I can't get that, and Ofborg can't test that
+    broken = stdenv.hostPlatform.isDarwin;
     maintainers = with maintainers; [ OPNA2608 ];
   };
 })
