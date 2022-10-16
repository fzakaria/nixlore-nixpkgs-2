From: "Ryan Burns" <rtburns@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mesa: fix builds without valgrind
Date: Sun, 16 Oct 2022 07:23:30 +0000
Message-ID: <196243.patch.9329d7f7a7ed@nixpkgs.nixlore.dev>
In-Reply-To: <196243@nixpkgs.nixlore.dev>
References: <196243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196243/commits/9329d7f7a7ed592b45b5854947fe2a6759f084fd
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Valgrind support must be explicitly disabled
when it is omitted from the build inputs
---
 pkgs/development/libraries/mesa/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
index 6b78a570cccb..b69e8594754a 100644
--- a/pkgs/development/libraries/mesa/default.nix
+++ b/pkgs/development/libraries/mesa/default.nix
@@ -130,6 +130,8 @@ self = stdenv.mkDerivation {
   ] ++ optionals enableOpenCL [
     "-Dgallium-opencl=icd" # Enable the gallium OpenCL frontend
     "-Dclang-libdir=${llvmPackages.clang-unwrapped.lib}/lib"
+  ] ++ optionals (!withValgrind) [
+    "-Dvalgrind=false"
   ];
 
   buildInputs = with xorg; [
