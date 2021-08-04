From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.gym: fix build
Date: Wed, 04 Aug 2021 20:36:51 +0000
Message-ID: <132701.patch.3661a2559382@nixpkgs.nixlore.dev>
In-Reply-To: <132701@nixpkgs.nixlore.dev>
References: <132701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132701/commits/3661a255938232d3517690452f0f4e5ff794d9a7
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested by running one of their code examples

(cherry picked from commit 13cef561850fc6ee01de09f945c0e6047c26ef3c)
---
 pkgs/development/python-modules/gym/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/gym/default.nix b/pkgs/development/python-modules/gym/default.nix
index a1cd76cd38e4..08f248acd302 100644
--- a/pkgs/development/python-modules/gym/default.nix
+++ b/pkgs/development/python-modules/gym/default.nix
@@ -29,6 +29,11 @@ buildPythonPackage rec {
     scipy
   ];
 
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace "Pillow<=8.2.0" "Pillow"
+  '';
+
   # The test needs MuJoCo that is not free library.
   doCheck = false;
 
