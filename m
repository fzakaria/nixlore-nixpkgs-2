From: "Claudio Bley" <claudio.bley@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pigz: 2.6 -> 2.7
Date: Tue, 28 Mar 2023 06:13:04 +0000
Message-ID: <223504.patch.edcb9dfee6e9@nixpkgs.nixlore.dev>
In-Reply-To: <223504@nixpkgs.nixlore.dev>
References: <223504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223504/commits/edcb9dfee6e9282aa3b7c2186e037af2676377ea
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/compression/pigz/default.nix | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/compression/pigz/default.nix b/pkgs/tools/compression/pigz/default.nix
index e7a1df5fd6cd..650db3761246 100644
--- a/pkgs/tools/compression/pigz/default.nix
+++ b/pkgs/tools/compression/pigz/default.nix
@@ -1,16 +1,24 @@
-{ lib, stdenv, fetchFromGitHub, zlib, util-linux }:
+{ lib, stdenv, fetchFromGitHub, fetchpatch, zlib, util-linux }:
 
 stdenv.mkDerivation rec {
   pname = "pigz";
-  version = "2.6";
+  version = "2.7";
 
   src = fetchFromGitHub {
       owner = "madler";
       repo = "${pname}";
       rev = "refs/tags/v${version}";
-      sha256 = "146qkmzi199xwmmf6bllanqfyl702fm1rnad8cd5r5yyrp5ks115";
+      sha256 = "sha256-RYp3vRwlI6S/lcib+3t7qLYFWv11GUnj1Cmxm9eaVro=";
   };
 
+  patches = [
+    # needed to build the pigzn test binary
+    (fetchpatch {
+      url = "https://github.com/madler/pigz/commit/67fd6e436f4f479aead529a719e24d6864cf1dfa.patch";
+      sha256 = "sha256-FkzLYob/WIVIB7eh03cdzpLy6SzoHLqEMsWyHdMTjbU=";
+    })
+  ];
+
   enableParallelBuilding = true;
 
   buildInputs = [ zlib ] ++ lib.optional stdenv.isLinux util-linux;
