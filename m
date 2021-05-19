From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] linuxPackages.dpdk: 20.05 -> 21.02
Date: Wed, 19 May 2021 01:15:45 +0000
Message-ID: <123605.patch.7381583338fb@nixpkgs.nixlore.dev>
In-Reply-To: <123605@nixpkgs.nixlore.dev>
References: <123605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123605/commits/7381583338fb3f85ade85702cc570991ad5d808b
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/dpdk/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/dpdk/default.nix b/pkgs/os-specific/linux/dpdk/default.nix
index e71da643bb42..ad8152790290 100644
--- a/pkgs/os-specific/linux/dpdk/default.nix
+++ b/pkgs/os-specific/linux/dpdk/default.nix
@@ -11,11 +11,11 @@ let
 
 in stdenv.mkDerivation rec {
   name = "dpdk-${version}" + lib.optionalString mod "-${kernel.version}";
-  version = "20.05";
+  version = "21.02";
 
   src = fetchurl {
     url = "https://fast.dpdk.org/rel/dpdk-${version}.tar.xz";
-    sha256 = "0h0xv2zwb91b9n29afg5ihn06a8q28in64hag2f112kc19f79jj8";
+    sha256 = "sha256-CZJKKoJVGqKZeKNoYYT4oQX1L1ZAsb4of1QLLJHpSJs=";
   };
 
   nativeBuildInputs = [
@@ -23,9 +23,13 @@ in stdenv.mkDerivation rec {
     meson
     ninja
     pkg-config
-    python3
+
+    # python3.withPackages isn't sufficient, because python3 during a
+    # meson build points to the one used by meson
+    python3.pkgs.pyelftools
     python3.pkgs.sphinx
   ];
+
   buildInputs = [
     jansson
     libbpf
