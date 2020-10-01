From: "ldesgoui" <ldesgoui@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mumble-overlay: fix outdated install phase
Date: Thu, 01 Oct 2020 22:20:24 +0000
Message-ID: <99337.patch.83edcc15ea9d@nixpkgs.nixlore.dev>
In-Reply-To: <99337@nixpkgs.nixlore.dev>
References: <99337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99337/commits/83edcc15ea9d453cad3c0915ad8aefc2ef24850a
X-GitHub-Login: ldesgoui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As it stands, the mumble-overlay install phase attemps to link
`{mumble}/lib/libmumble.so.1.2.*` to its output's `lib/libmumble.so.1`,
this has stopped matching any file ever since mumble has passed
version 1.3.
Instead, we simply link from `{mumble}/lib/libmumble.so.1`
---
 pkgs/applications/networking/mumble/overlay.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/mumble/overlay.nix b/pkgs/applications/networking/mumble/overlay.nix
index babb3812bb92..d3af518a3c54 100644
--- a/pkgs/applications/networking/mumble/overlay.nix
+++ b/pkgs/applications/networking/mumble/overlay.nix
@@ -12,11 +12,13 @@ in stdenv.mkDerivation {
 
   installPhase = ''
     mkdir -p $out/lib
-    ln -s ${mumble}/lib/libmumble.so.1.2.* $out/lib/libmumble.so.1
+    ln -s ${mumble}/lib/libmumble.so.1 $out/lib/
+
     ${lib.optionalString (mumble_i686 != null) ''
       mkdir -p $out/lib32
-      ln -s ${mumble_i686}/lib/libmumble.so.1.2.* $out/lib32/libmumble.so.1
+      ln -s ${mumble_i686}/lib/libmumble.so.1 $out/lib32/
     ''}
+
     install -Dm755 scripts/mumble-overlay $out/bin/mumble-overlay
     sed -i "s,/usr/lib,$out/lib,g" $out/bin/mumble-overlay
     sed -i '2iPATH="${binPath}:$PATH"' $out/bin/mumble-overlay
