From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] multitail: 6.5.0 -> 6.5.2
Date: Sun, 11 Sep 2022 08:45:37 +0000
Message-ID: <190755.patch.fe87f6ee53bd@nixpkgs.nixlore.dev>
In-Reply-To: <190755@nixpkgs.nixlore.dev>
References: <190755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190755/commits/fe87f6ee53bd8093fce5b4a7dcfbf9f4d9f9204b
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch also moves to use the github fork of multitail, which seems
to be the maintained version of the project now.

This update removes the need for patches.

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 pkgs/tools/misc/multitail/default.nix | 22 +++++++---------------
 1 file changed, 7 insertions(+), 15 deletions(-)

diff --git a/pkgs/tools/misc/multitail/default.nix b/pkgs/tools/misc/multitail/default.nix
index b551d16480d4..4c48f102f497 100644
--- a/pkgs/tools/misc/multitail/default.nix
+++ b/pkgs/tools/misc/multitail/default.nix
@@ -1,24 +1,16 @@
-{ lib, stdenv, fetchurl, fetchpatch, ncurses, pkg-config }:
+{ lib, stdenv, fetchFromGitHub, fetchpatch, ncurses, pkg-config }:
 
 stdenv.mkDerivation rec {
-  version = "6.5.0";
+  version = "6.5.2";
   pname = "multitail";
 
-  src = fetchurl {
-    url = "https://www.vanheusden.com/multitail/${pname}-${version}.tgz";
-    sha256 = "1vd9vdxyxsccl64ilx542ya5vlw2bpg6gnkq1x8cfqy6vxvmx7dj";
+  src = fetchFromGitHub {
+    owner = "halturin";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-DMYcoHOaX4bToDE8qpXmg5tbTYGkiwtPJd0/qy4uD54=";
   };
 
-  patches = [
-    # Fix pending upstream inclusion for ncurses-6.3:
-    #  https://github.com/halturin/multitail/pull/4
-    (fetchpatch {
-      name = "ncurses-6.3.patch";
-      url = "https://github.com/halturin/multitail/commit/d7d10f3bce261074c116eba9f924b61f43777662.patch";
-      sha256 = "0kyp9l6v92mz6d3h34j11gs5kh3sf2nv76mygqfxb800vd8r0cgg";
-    })
-  ];
-
   nativeBuildInputs = [ pkg-config ];
 
   buildInputs = [ ncurses ];
