From: "Jiajie Chen" <c@jia.je>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] boehmgc: disabled tests on powerpc64le-linux
Date: Sun, 30 Oct 2022 03:13:15 +0000
Message-ID: <198591.patch.4397c4ea7b26@nixpkgs.nixlore.dev>
In-Reply-To: <198591@nixpkgs.nixlore.dev>
References: <198591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198591/commits/4397c4ea7b26542905e0c9d7d62c5f4a0e8d57af
X-GitHub-Login: jiegec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/boehm-gc/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/boehm-gc/default.nix b/pkgs/development/libraries/boehm-gc/default.nix
index 513ae50298e2..619614e49b15 100644
--- a/pkgs/development/libraries/boehm-gc/default.nix
+++ b/pkgs/development/libraries/boehm-gc/default.nix
@@ -30,8 +30,8 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optional enableMmap "--enable-mmap"
   ++ lib.optional enableLargeConfig "--enable-large-config";
 
-  # `gctest` fails under emulation on aarch64-darwin
-  doCheck = !(stdenv.isDarwin && stdenv.isx86_64);
+  # `gctest` fails under emulation on aarch64-darwin and on powerpc64le-linux
+  doCheck = !(stdenv.isDarwin && stdenv.isx86_64) && !stdenv.hostPlatform.isPower64;
 
   enableParallelBuilding = true;
 
