From: "Thomas Bereknyei" <tomberek@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] [20.09] mpv: backport security fix
Date: Tue, 06 Apr 2021 19:13:47 +0000
Message-ID: <118683.patch.a0711a2c0b94@nixpkgs.nixlore.dev>
In-Reply-To: <118683@nixpkgs.nixlore.dev>
References: <118683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118683/commits/a0711a2c0b946d773debed53dca9c514b09d9ddb
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport of relevant patch to 0.32.0

Version 0.33.1 fixes a security vulnerability. See
https://github.com/mpv-player/mpv/releases/tag/v0.33.1 for more
information.

(cherry picked from commit ff4e2fa19d35e7d8b9311e6788411a04ed47d582)
---
 pkgs/applications/video/mpv/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/video/mpv/default.nix b/pkgs/applications/video/mpv/default.nix
index 697a468f8908..ad46d75a755b 100644
--- a/pkgs/applications/video/mpv/default.nix
+++ b/pkgs/applications/video/mpv/default.nix
@@ -196,13 +196,17 @@ in stdenv.mkDerivation rec {
     python3 TOOLS/osxbundle.py -s build/mpv
   '';
 
-  patches = stdenv.lib.optionals stdenv.isDarwin [
+  patches = (stdenv.lib.optionals stdenv.isDarwin [
     # Fix cocoa backend. Remove with the next release
     (fetchpatch {
       url = "https://github.com/mpv-player/mpv/commit/188169854313b99d01da8f69fe129f0a487eb7c4.patch";
       sha256 = "062sz4666prb2wg1rn5q8brqkzlq6lxn8sxic78a8lb0125c01f7";
     })
-  ];
+  ]) ++ [
+    (fetchpatch {
+      url = "https://github.com/mpv-player/mpv/commit/d0c530919d8cd4d7a774e38ab064e0fabdae34e6.patch";
+      sha256 = "1cxfdvzxm963kaiign876ypbr1zs762vr5bcww0mc9spgdxzjcx2";
+    })];
 
   postInstall = ''
     # Use a standard font
