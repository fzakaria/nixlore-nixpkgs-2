From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.torch: disable LLVM BOLT explicitly
Date: Fri, 20 Nov 2026 03:52:47 +0000
Message-ID: <590726.patch.c67cdc8fe3ed@nixpkgs.nixlore.dev>
In-Reply-To: <590726@nixpkgs.nixlore.dev>
References: <590726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590726/commits/c67cdc8fe3ed2799359e35f6f0c6f361985e7036
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since 2.15.0, torch's CMakeLists.txt defaults USE_LLVM_BOLT to ON for
Linux aarch64 CUDA builds that use the prioritized-text linker script (on
by default there) whenever find_program finds an llvm-bolt >= 21, and then
optimizes libtorch with the profiles committed in
cmake/bolt_profiles/torch.tar.zst:
https://github.com/pytorch/pytorch/blob/v2.15.0/CMakeLists.txt#L550-L568
https://github.com/pytorch/pytorch/blob/v2.15.0/CMakeLists.txt#L959-L985

Nothing in our build puts llvm-bolt on PATH today, so this doesn't change
the output, but whether the aarch64 CUDA build is BOLTed shouldn't depend
on an incidental PATH entry (e.g. from an override adding llvmPackages.bolt
to nativeBuildInputs). Set it off explicitly, as is already done for
USE_MPI.

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
---
 pkgs/development/python-modules/torch/source/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/torch/source/default.nix b/pkgs/development/python-modules/torch/source/default.nix
index b1c5c9cae961..2494b5dd7b76 100644
--- a/pkgs/development/python-modules/torch/source/default.nix
+++ b/pkgs/development/python-modules/torch/source/default.nix
@@ -613,6 +613,10 @@ buildPythonPackage.override { inherit stdenv; } (finalAttrs: {
     # CMake defaults USE_MPI to ON and silently disables it when MPI isn't found; make the choice explicit.
     USE_MPI = setBool MPISupport;
 
+    # CMake defaults USE_LLVM_BOLT to ON for aarch64-linux CUDA builds whenever an llvm-bolt >= 21 is on PATH, and then
+    # BOLTs the libraries with the profiles in cmake/bolt_profiles; keep it off rather than dependent on PATH.
+    USE_LLVM_BOLT = setBool false;
+
     # Set the correct Python library path, broken since
     # https://github.com/pytorch/pytorch/commit/3d617333e
     PYTHON_LIB_REL_PATH = "${placeholder "out"}/${python.sitePackages}";
