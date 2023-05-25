From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.lightgbm: disable gpu support on darwin
Date: Thu, 25 May 2023 12:01:28 +0000
Message-ID: <233982.patch.ad00d58a9465@nixpkgs.nixlore.dev>
In-Reply-To: <233982@nixpkgs.nixlore.dev>
References: <233982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233982/commits/ad00d58a94657d5c37c3ec75ef9d495826fda4c0
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 602bfd6a31a752ea4f92794928e5b491a32a02d3)
---
 pkgs/development/python-modules/lightgbm/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/lightgbm/default.nix b/pkgs/development/python-modules/lightgbm/default.nix
index 71604af72977..edd8a13b86da 100644
--- a/pkgs/development/python-modules/lightgbm/default.nix
+++ b/pkgs/development/python-modules/lightgbm/default.nix
@@ -12,7 +12,7 @@
 , ocl-icd
 , opencl-headers
 , boost
-, gpuSupport ? true
+, gpuSupport ? stdenv.isLinux
 }:
 
 buildPythonPackage rec {
