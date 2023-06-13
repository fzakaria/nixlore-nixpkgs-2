From: "Samuel Ainsworth" <sam.ainsworth@getcruise.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] python3Packages.jaxlib-bin: fix build on aarch64-darwin
Date: Tue, 13 Jun 2023 22:43:42 +0000
Message-ID: <237648.patch.a2bc3fa803fc@nixpkgs.nixlore.dev>
In-Reply-To: <237648@nixpkgs.nixlore.dev>
References: <237648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237648/commits/a2bc3fa803fcaf3bc040f0a9d4bb0441b833b78f
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/jaxlib/bin.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/jaxlib/bin.nix b/pkgs/development/python-modules/jaxlib/bin.nix
index 9e14bda848e0..15a86fada138 100644
--- a/pkgs/development/python-modules/jaxlib/bin.nix
+++ b/pkgs/development/python-modules/jaxlib/bin.nix
@@ -39,6 +39,7 @@ in
 
 assert cudaSupport -> lib.versionAtLeast cudatoolkit.version "11.1";
 assert cudaSupport -> lib.versionAtLeast cudnn.version "8.2";
+assert cudaSupport -> stdenv.isLinux;
 
 let
   version = "0.4.12";
@@ -94,7 +95,7 @@ buildPythonPackage rec {
 
   # Prebuilt wheels are dynamically linked against things that nix can't find.
   # Run `autoPatchelfHook` to automagically fix them.
-  nativeBuildInputs = [ autoPatchelfHook ] ++ lib.optionals cudaSupport [ addOpenGLRunpath ];
+  nativeBuildInputs = lib.optionals stdenv.isLinux [ autoPatchelfHook ] ++ lib.optionals cudaSupport [ addOpenGLRunpath ];
 
   # Dynamic link dependencies
   buildInputs = [ stdenv.cc.cc.lib ];
