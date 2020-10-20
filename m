From: "Jonas Meurer" <jmpunkt@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] luxcorerender: fix compilation
Date: Tue, 20 Oct 2020 17:22:32 +0000
Message-ID: <101195.patch.ba438f9bb711@nixpkgs.nixlore.dev>
In-Reply-To: <101195@nixpkgs.nixlore.dev>
References: <101195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101195/commits/ba438f9bb71143823e8efd3e4f5f40e28a5674db
X-GitHub-Login: jmpunkt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nix overwrites the include path for the OpenCL headers. However, the
overwrite does not include the required headers. The compilation fails
due to missing header files (<CL/cl.hpp>). Removing the overwrite
allows CMake to find the required headers.
---
 pkgs/tools/graphics/luxcorerender/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/graphics/luxcorerender/default.nix b/pkgs/tools/graphics/luxcorerender/default.nix
index 3afb6ebd9877..5bbad66cbf46 100644
--- a/pkgs/tools/graphics/luxcorerender/default.nix
+++ b/pkgs/tools/graphics/luxcorerender/default.nix
@@ -54,8 +54,8 @@ in stdenv.mkDerivation {
     "-DEMBREE_INCLUDE_PATH=${embree2}/include"
     "-DEMBREE_LIBRARY=${embree2}/lib/libembree.so"
     "-DBoost_PYTHON_LIBRARY_RELEASE=${boost_static}/lib/libboost_python3-mt.so"
-  ] ++ stdenv.lib.optional withOpenCL
-       "-DOPENCL_INCLUDE_DIR=${opencl-headers}/include";
+  ];
+
   preConfigure = ''
     NIX_CFLAGS_COMPILE+=" -isystem ${python}/include/python${python.pythonVersion}"
     NIX_LDFLAGS+=" -lpython3"
