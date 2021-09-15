From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] liba52: 0.7.4 -> unstable-2009-12-08
Date: Wed, 15 Sep 2021 01:54:52 +0000
Message-ID: <137942.patch.47856660b42b@nixpkgs.nixlore.dev>
In-Reply-To: <137942@nixpkgs.nixlore.dev>
References: <137942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137942/commits/47856660b42b95f14a3ead89e08fc241b1170ef5
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The SourceForge site hasn't seen a release since 2002; the VideoLAN
repository has over 7 years of additional changes and fixes, including
quite a few by the maintainer listed on the SF site, so I'm going to
take it as the canonical repository. I'm not sure if these ever saw
formal release, so I've just tagged it with a commit date.

VLC needs a trivial patch to accommodate a slight API change; this was
previously reported and rejected in 2010
(https://code.videolan.org/videolan/vlc/-/issues/3731) and a patch was
shared and considered, but never applied, in 2012
(https://mailman.videolan.org/pipermail/vlc-devel/2012-January/084325.html).
I considered backing out this update in light of this, but I think
carrying the tiny VLC patch is probably the better approach;
other downstream consumers like GStreamer already handle both APIs, and
the unreleased commits include some important-looking fixes (including
potential UB).

All of this is probably irrelevant in practice, since VLC prefers using
libavcodec to decode AC3 where possible, and I imagine other software
either follows suit or ought to. Arguably the liba52 package should just
be removed.
---
 pkgs/applications/video/vlc/default.nix       |  4 +++
 pkgs/development/libraries/liba52/default.nix | 25 +++++++++++--------
 2 files changed, 19 insertions(+), 10 deletions(-)

diff --git a/pkgs/applications/video/vlc/default.nix b/pkgs/applications/video/vlc/default.nix
index cf21e930c137..a7db294f54e2 100644
--- a/pkgs/applications/video/vlc/default.nix
+++ b/pkgs/applications/video/vlc/default.nix
@@ -71,6 +71,10 @@ stdenv.mkDerivation rec {
   postPatch = ''
     substituteInPlace modules/text_renderer/freetype/platform_fonts.h --replace \
       /usr/share/fonts/truetype/freefont ${freefont_ttf}/share/fonts/truetype
+
+    # Fix compilation with the unreleased liba52 in nixpkgs.
+    substituteInPlace modules/codec/a52.c \
+      --replace 'a52_init( 0 )' 'a52_init()'
   '';
 
   # - Touch plugins (plugins cache keyed off mtime and file size:
diff --git a/pkgs/development/libraries/liba52/default.nix b/pkgs/development/libraries/liba52/default.nix
index 59c6794eae52..932e2f8ebfe2 100644
--- a/pkgs/development/libraries/liba52/default.nix
+++ b/pkgs/development/libraries/liba52/default.nix
@@ -1,22 +1,27 @@
-{lib, stdenv, fetchurl}:
+{ lib
+, stdenv
+, fetchFromGitLab
+, autoreconfHook
+}:
 
 stdenv.mkDerivation rec {
   pname = "liba52";
-  version = "0.7.4";
+  version = "unstable-2009-12-08";
 
-  src = fetchurl {
-    url = "https://${pname}.sourceforge.net/files/a52dec-${version}.tar.gz";
-    sha256 = "oh1ySrOzkzMwGUNTaH34LEdbXfuZdRPu9MJd5shl7DM=";
+  src = fetchFromGitLab {
+    domain = "code.videolan.org";
+    owner = "videolan";
+    repo = pname;
+    rev = "ed8b14b70fc9a344e43c820fd94a542b2a5a75bb";
+    sha256 = "1ynxh4s1pdqjfirdy3j0kcbbl1pfl5sdkq2w91s2npsfh74jsc8x";
   };
 
-  configureFlags = [
-    "--enable-shared"
-  ];
-
   makeFlags = [
     "AR=${stdenv.cc.targetPrefix}ar"
   ];
 
+  nativeBuildInputs = [ autoreconfHook ];
+
   # fails 1 out of 1 tests with "BAD GLOBAL SYMBOLS" on i686
   # which can also be fixed with
   # hardeningDisable = lib.optional stdenv.isi686 "pic";
@@ -25,7 +30,7 @@ stdenv.mkDerivation rec {
 
   meta = with lib; {
     description = "ATSC A/52 stream decoder";
-    homepage = "https://liba52.sourceforge.io/";
+    homepage = "https://code.videolan.org/videolan/liba52";
     platforms = platforms.unix;
     license = licenses.gpl2Plus;
   };
