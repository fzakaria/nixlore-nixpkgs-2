From: "Raven Hallsby" <raven@hallsby.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] octavePackages.audio: Add octavePackages.signal as required package
Date: Mon, 14 Dec 2026 03:46:59 +0000
Message-ID: <602173.patch.9e873fca0825@nixpkgs.nixlore.dev>
In-Reply-To: <602173@nixpkgs.nixlore.dev>
References: <602173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602173/commits/9e873fca082524ee2ea97482f601d73c015a4616
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Audio 2.0.12 added octavePackages.signal as an optional dependency,
and it seems like 2.0.13 made it a mandatory dependency for running
all of the tests.
---
 pkgs/development/octave-modules/audio/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/octave-modules/audio/default.nix b/pkgs/development/octave-modules/audio/default.nix
index d25afb0d170c..4252e36763a3 100644
--- a/pkgs/development/octave-modules/audio/default.nix
+++ b/pkgs/development/octave-modules/audio/default.nix
@@ -7,6 +7,7 @@
   alsa-lib,
   rtmidi,
   pkg-config,
+  signal,
   autoreconfHook,
 }:
 
@@ -21,6 +22,10 @@ buildOctavePackage rec {
     hash = "sha256-S/CFXhoCFWx2MaHC82ypoZhjlDp7OwUV5H7MtGy2WfY=";
   };
 
+  requiredOctavePackages = [
+    signal
+  ];
+
   nativeBuildInputs = [
     pkg-config
     autoreconfHook
