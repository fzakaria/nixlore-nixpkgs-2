From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dpdk: propagate libraries
Date: Sun, 20 Feb 2022 12:23:32 +0000
Message-ID: <161053.patch.8c5e3302a0a3@nixpkgs.nixlore.dev>
In-Reply-To: <161053@nixpkgs.nixlore.dev>
References: <161053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161053/commits/8c5e3302a0a34325450bc566dd332fc89877954d
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/dpdk/default.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/os-specific/linux/dpdk/default.nix b/pkgs/os-specific/linux/dpdk/default.nix
index 1e4f50e42df3..293b6d6960be 100644
--- a/pkgs/os-specific/linux/dpdk/default.nix
+++ b/pkgs/os-specific/linux/dpdk/default.nix
@@ -30,13 +30,8 @@ in stdenv.mkDerivation rec {
     python3.pkgs.pyelftools
   ];
   buildInputs = [
-    jansson
-    libbpf
-    libelf
-    libpcap
     numactl
-    openssl.dev
-    zlib
+    openssl
     python3
   ] ++ lib.optionals mod kernel.moduleBuildDependencies;
 
@@ -46,6 +41,10 @@ in stdenv.mkDerivation rec {
     rdma-core
     # Requested by pkg-config.
     libbsd
+    libbpf
+    libelf
+    libpcap
+    jansson
   ];
 
   postPatch = ''
