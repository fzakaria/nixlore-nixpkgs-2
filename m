From: =?utf-8?q?Christian_K=C3=B6gler?= <ck3d@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] onnxruntime: fix paths in pkg-config file
Date: Tue, 27 Sep 2022 10:45:37 +0000
Message-ID: <193163.patch.0d873b37168a@nixpkgs.nixlore.dev>
In-Reply-To: <193163@nixpkgs.nixlore.dev>
References: <193163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193163/commits/0d873b37168a124e44b0a94c915ad0607345f407
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/onnxruntime/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/libraries/onnxruntime/default.nix b/pkgs/development/libraries/onnxruntime/default.nix
index e3ef22676412..77730cb8820e 100644
--- a/pkgs/development/libraries/onnxruntime/default.nix
+++ b/pkgs/development/libraries/onnxruntime/default.nix
@@ -86,6 +86,9 @@ stdenv.mkDerivation rec {
   postPatch = ''
     substituteInPlace cmake/external/abseil-cpp.cmake \
       --replace "${abseil.url}" "${abseil}"
+
+    substituteInPlace cmake/libonnxruntime.pc.cmake.in \
+      --replace '$'{prefix}/@CMAKE_INSTALL_ @CMAKE_INSTALL_
   '';
 
   postInstall = ''
