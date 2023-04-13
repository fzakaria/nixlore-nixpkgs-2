From: "Brian McKenna" <brian@brianmckenna.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dtrx: 8.4.0 -> 8.5.0
Date: Thu, 13 Apr 2023 00:27:55 +0000
Message-ID: <225953.patch.9e78b53f0461@nixpkgs.nixlore.dev>
In-Reply-To: <225953@nixpkgs.nixlore.dev>
References: <225953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225953/commits/9e78b53f04613f78beaf234575b6803123808d47
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Combined with a fix for: https://github.com/dtrx-py/dtrx/issues/45

Not sure what changed on nixpkgs side to start triggering this issue.
Maybe a change in setuptools?
---
 pkgs/tools/compression/dtrx/default.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/compression/dtrx/default.nix b/pkgs/tools/compression/dtrx/default.nix
index c99d40cbc92f..5506bc766c88 100644
--- a/pkgs/tools/compression/dtrx/default.nix
+++ b/pkgs/tools/compression/dtrx/default.nix
@@ -21,15 +21,20 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "dtrx";
-  version = "8.4.0";
+  version = "8.5.0";
 
   src = fetchFromGitHub {
     owner = "dtrx-py";
     repo = "dtrx";
     rev = "refs/tags/${version}";
-    sha256 = "sha256-G+W0qY8s30cYSmOEy9Kkx+Wr48n7+6FuzL34GvwdKtg=";
+    sha256 = "sha256-jx2IHa7Ztg8Dbwgm8mSJQKtNpg0sg5axGssBMTAMDI0=";
   };
 
+  # https://github.com/dtrx-py/dtrx/issues/45
+  patchPhase = ''
+    sed -i "s/platform==unsupported/# platform==unsupported/" setup.cfg
+  '';
+
   postInstall =
     let
       archivers = lib.makeBinPath (
@@ -41,7 +46,7 @@ python3Packages.buildPythonApplication rec {
       wrapProgram "$out/bin/dtrx" --prefix PATH : "${archivers}"
     '';
 
-  buildInputs = [ python3Packages.twine ];
+  nativeBuildInputs = [ python3Packages.invoke ];
 
   meta = with lib; {
     description = "Do The Right Extraction: A tool for taking the hassle out of extracting archives";
