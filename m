From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 47/66] ninja: patch issues on 32-bit platforms
Date: Tue, 28 Mar 2023 16:52:32 +0000
Message-ID: <223595.patch.3ced28b6a31d@nixpkgs.nixlore.dev>
In-Reply-To: <223595@nixpkgs.nixlore.dev>
References: <223595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223595/commits/3ced28b6a31d18d57bd965e0e6a27188a6c38726
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #68241
> Value too large for defined data type
https://hydra.nixos.org/build/213266252

(cherry picked from commit 9434136df388462ad7562f16b78cd94ff8a3c5e6)
---
 pkgs/development/tools/build-managers/ninja/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/tools/build-managers/ninja/default.nix b/pkgs/development/tools/build-managers/ninja/default.nix
index f80f0289dbe8..c2b80d71f9df 100644
--- a/pkgs/development/tools/build-managers/ninja/default.nix
+++ b/pkgs/development/tools/build-managers/ninja/default.nix
@@ -35,6 +35,15 @@ stdenv.mkDerivation rec {
     libxslt.bin
   ];
 
+  patches = lib.optionals stdenv.is32bit [
+    # Otherwise ninja may fail on some files in a larger FS.
+    (fetchpatch {
+      name = "stat64.patch";
+      url = "https://github.com/ninja-build/ninja/commit/7bba11ae704efc84cac5fde5e9be53f653f237d1.diff";
+      hash = "sha256-tINS57xLh1lwnYFWCQs5OudfgtIShaOh5zbmv7w5BnQ=";
+    })
+  ];
+
   buildPhase = ''
     runHook preBuild
 
