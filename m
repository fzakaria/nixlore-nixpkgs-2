From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] coreboot-toolchain: Use git repository as source
Date: Sun, 03 Oct 2021 15:12:11 +0000
Message-ID: <140383.patch.cff7863c34b7@nixpkgs.nixlore.dev>
In-Reply-To: <140383@nixpkgs.nixlore.dev>
References: <140383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140383/commits/cff7863c34b759810a73b6db0e91b032b338ccf8
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 .../tools/misc/coreboot-toolchain/default.nix          | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/tools/misc/coreboot-toolchain/default.nix b/pkgs/development/tools/misc/coreboot-toolchain/default.nix
index c8f1a3e420a2..a7e0fecf2c07 100644
--- a/pkgs/development/tools/misc/coreboot-toolchain/default.nix
+++ b/pkgs/development/tools/misc/coreboot-toolchain/default.nix
@@ -56,15 +56,15 @@ let
     sha256 = "1l1gxs5ncdbgz91lsl4y7w5aapask3w02q9inayb2m5bwlwq6jrw";
   };
 
-  tar_coreboot_name = "coreboot-${version_coreboot}.tar.xz";
-  tar_coreboot = fetchurl {
-    url = "https://coreboot.org/releases/${tar_coreboot_name}";
-    sha256 = "0viw2x4ckjwiylb92w85k06b0g9pmamjy2yqs7fxfqbmfadkf1yr";
+  coreboot = fetchgit {
+    url = "https://review.coreboot.org/coreboot";
+    rev = "${version_coreboot}";
+    sha256 = "00xr74yc0kj9rrqa1a8b7bih865qlp9i4zs67ysavkfrjrwwssxm";
   };
 in stdenvNoCC.mkDerivation rec {
   pname = "coreboot-toolchain";
   version = version_coreboot;
-  src = tar_coreboot;
+  src = coreboot;
 
   nativeBuildInputs = [ perl curl gnumake git bison ];
 
