From: "Dmitriy Nikiforov" <tuningiposadka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] xmrig: add cmake flags to build with CUDA
Date: Wed, 05 Apr 2023 18:07:01 +0000
Message-ID: <224848.patch.3d7e0d068204@nixpkgs.nixlore.dev>
In-Reply-To: <224848@nixpkgs.nixlore.dev>
References: <224848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224848/commits/3d7e0d068204fc749a1a7f9c08218cc82ff88bd9
X-GitHub-Login: 0x241F31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/xmrig/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/misc/xmrig/default.nix b/pkgs/applications/misc/xmrig/default.nix
index d48c7bd663e7..6f0c195f3fbe 100644
--- a/pkgs/applications/misc/xmrig/default.nix
+++ b/pkgs/applications/misc/xmrig/default.nix
@@ -37,6 +37,10 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     cmake
   ];
+  cmakeFlags = [
+    "-DWITH_CUDA=ON"
+    "-DWITH_NVML=ON"
+  ];
 
   buildInputs = [
     libuv
