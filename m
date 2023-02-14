From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] webkitgtk: limit build cores
Date: Tue, 14 Feb 2023 19:37:33 +0000
Message-ID: <216363.patch.f3f5bfa34052@nixpkgs.nixlore.dev>
In-Reply-To: <216363@nixpkgs.nixlore.dev>
References: <216363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216363/commits/f3f5bfa3405267869c205c0a9a71bd2f8c87f9f3
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

24 cores with 32G + zram is not enough memory to build webkitgtk;

with this im able to build webkitgtk in 34 minutes
---
 pkgs/development/libraries/webkitgtk/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/libraries/webkitgtk/default.nix b/pkgs/development/libraries/webkitgtk/default.nix
index 99ee89edcac3..a5179518f26d 100644
--- a/pkgs/development/libraries/webkitgtk/default.nix
+++ b/pkgs/development/libraries/webkitgtk/default.nix
@@ -105,6 +105,9 @@ stdenv.mkDerivation (finalAttrs: {
     # this, maybe make cmake not look up executables in
     # CMAKE_PREFIX_PATH.
     cmakeFlags+=" -DCMAKE_IGNORE_PATH=${lib.getBin gettext}/bin"
+  '' + ''
+    # the various components of webkitgtk take a massive amount of memory to build
+    export NIX_BUILD_CORES=$((NIX_BUILD_CORES > 12 ? 12 : NIX_BUILD_CORES))
   '';
 
   nativeBuildInputs = [
