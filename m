From: "Tom Westerhout" <14264576+twesterhout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] halide: disable fuzzing tests
Date: Mon, 21 Aug 2023 13:52:11 +0000
Message-ID: <250545.patch.f6370efdfbb5@nixpkgs.nixlore.dev>
In-Reply-To: <250545@nixpkgs.nixlore.dev>
References: <250545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250545/commits/f6370efdfbb57b08b5ee1b18a535dea1b2938c52
X-GitHub-Login: twesterhout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/halide/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/compilers/halide/default.nix b/pkgs/development/compilers/halide/default.nix
index 232a006e4cf5..7684ffded9ea 100644
--- a/pkgs/development/compilers/halide/default.nix
+++ b/pkgs/development/compilers/halide/default.nix
@@ -57,6 +57,10 @@ stdenv.mkDerivation rec {
     "-DTARGET_WEBASSEMBLY=OFF"
     # Disable performance tests since they may fail on busy machines
     "-DWITH_TEST_PERFORMANCE=OFF"
+    # Disable fuzzing tests -- this has become the default upstream after the
+    # v16 release (See https://github.com/halide/Halide/commit/09c5d1d19ec8e6280ccbc01a8a12decfb27226ba)
+    # These tests also fail to compile on Darwin because of some missing command line options...
+    "-DWITH_TEST_FUZZ=OFF"
   ];
 
   doCheck = true;
