From: "fomichevmi" <59839128+fomichevmi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fakeroot: 1.29 -> 1.32
Date: Thu, 24 Aug 2023 11:25:40 +0000
Message-ID: <251145.patch.eee6cfc62e78@nixpkgs.nixlore.dev>
In-Reply-To: <251145@nixpkgs.nixlore.dev>
References: <251145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251145/commits/eee6cfc62e7887d9f258189937ac8ed8890c8acc
X-GitHub-Login: fomichevmi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1.29 is not available under the existing link
---
 pkgs/tools/system/fakeroot/default.nix | 11 +++--------
 1 file changed, 3 insertions(+), 8 deletions(-)

diff --git a/pkgs/tools/system/fakeroot/default.nix b/pkgs/tools/system/fakeroot/default.nix
index 4ca22cb238590..8b4b2fc79f538 100644
--- a/pkgs/tools/system/fakeroot/default.nix
+++ b/pkgs/tools/system/fakeroot/default.nix
@@ -9,21 +9,16 @@
 }:
 
 stdenv.mkDerivation rec {
-  version = "1.29";
+  version = "1.32.1";
   pname = "fakeroot";
 
   src = fetchurl {
-    url = "http://http.debian.net/debian/pool/main/f/fakeroot/fakeroot_${version}.orig.tar.gz";
-    sha256 = "sha256-j7uvt4DJFz46zkoEr7wdkA8zfzIWiDk59cfbNDG+fCA=";
+    url = "http://deb.debian.org/debian/pool/main/f/${pname}/${pname}_${version}.orig.tar.gz";
+    sha256 = "1rll7qc4mby1h4b0sh8crgj0q5zmhl8wdxqjc5dwri5gbgvb0wn0";
   };
 
   patches = lib.optionals stdenv.isLinux [
     ./einval.patch
-    (fetchpatch {
-      name = "also-wrap-stat-library-call.patch";
-      url = "https://sources.debian.org/data/main/f/fakeroot/1.29-1/debian/patches/also-wrap-stat-library-call.patch";
-      sha256 = "0p7lq6m31k3rqsnjbi06a8ykdqa3cp4y5ngsjyk3q1269gx59x8b";
-    })
 
     # patches needed for musl libc, borrowed from alpine packaging.
     # it is applied regardless of the environment to prevent patchrot
