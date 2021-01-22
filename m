From: "Monson Shao" <holymonson@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] darwin.libdispatch: fixing pure libdispatch
Date: Fri, 22 Jan 2021 08:59:09 +0000
Message-ID: <110452.patch.204725755636@nixpkgs.nixlore.dev>
In-Reply-To: <110452@nixpkgs.nixlore.dev>
References: <110452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110452/commits/204725755636a3b8d0fe7182da6ee8fb0affff82
X-GitHub-Login: holymonson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../darwin/swift-corelibs/libdispatch.nix     | 36 ++++++++++++++-----
 1 file changed, 28 insertions(+), 8 deletions(-)

diff --git a/pkgs/os-specific/darwin/swift-corelibs/libdispatch.nix b/pkgs/os-specific/darwin/swift-corelibs/libdispatch.nix
index a5b4b2a52df1..e985a3a7c89f 100644
--- a/pkgs/os-specific/darwin/swift-corelibs/libdispatch.nix
+++ b/pkgs/os-specific/darwin/swift-corelibs/libdispatch.nix
@@ -1,13 +1,33 @@
-{ stdenv, fetchFromGitHub, cmake, apple_sdk_sierra, xnu-new }:
+{ lib, stdenv, fetchFromGitHub, fetchpatch, cmake, ninja }:
 
 stdenv.mkDerivation rec {
-  name = "swift-corelibs-libdispatch";
+  pname   = "libdispatch";
+  version = "swift-5.3.2"; # not the real version, APPLE refuse to give one. https://github.com/apple/swift-corelibs-foundation/commit/df3ec55fe6c162d590a7653d89ad669c2b9716b1#commitcomment-30442619
+
   src = fetchFromGitHub {
-    owner = "apple";
-    repo = name;
-    rev = "f83b5a498bad8e9ff8916183cf6e8ccf677c346b";
-    sha256 = "1czkyyc9llq2mnqfp19mzcfsxzas0y8zrk0gr5hg60acna6jkz2l";
+    owner  = "apple";
+    repo   = "swift-corelibs-libdispatch";
+    rev    = "${version}-RELEASE";
+    sha256 = "1bb32dqzijaqwz7wx919f7l50pk16smyi5cbc9vf9gr0d9grk8mw";
+  };
+
+  # TODO: patches may be in upstream. Check if they can be dropped in next update.
+  patches = [
+    # fix unneeded link BlocksRuntime
+    (fetchpatch {
+      url = "https://github.com/apple/swift-corelibs-libdispatch/pull/555/commits/f32bd924141d3740d4acdb3e3da27be517525cd5.patch";
+      sha256 = "1dg8l87marrqvnz68b6lpyvbb3zyzjiwzcnahddd07z0dqajgp9r";
+    })
+  ];
+
+  cmakeFlags = [
+    "-D INSTALL_PRIVATE_HEADERS=ON"
+  ];
+
+  nativeBuildInputs = [ cmake ninja ];
+
+  meta = with lib; {
+    platforms   = platforms.darwin; # In fact it could build on linux too, but I doubt if anyone wants it.
+    license     = licenses.apsl20;
   };
-  nativeBuildInputs = [ cmake ];
-  buildInputs = [ apple_sdk_sierra.sdk xnu-new ];
 }
