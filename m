From: "Michal Sojka" <michal.sojka@cvut.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnuplot_qt: fix build failure
Date: Tue, 02 May 2023 14:15:38 +0000
Message-ID: <229479.patch.75ffffd39028@nixpkgs.nixlore.dev>
In-Reply-To: <229479@nixpkgs.nixlore.dev>
References: <229479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229479/commits/75ffffd39028c4d72e830e07d20c9a50a6689cb1
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Recently, wrapQtAppsHook was switched from shell to binary wrapper.
The binary wrapper does not support --run, which is used by gnuplot.
When gnuplot is built with Qt terminal, it "inherits" the wrong
wrapping function from Qt. In this commit we replace the wrapping
function back to the one generating a shell wrapper.

Fixes #229425.
---
 pkgs/tools/graphics/gnuplot/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/graphics/gnuplot/default.nix b/pkgs/tools/graphics/gnuplot/default.nix
index 5f96eb9f8d22..d138624911f6 100644
--- a/pkgs/tools/graphics/gnuplot/default.nix
+++ b/pkgs/tools/graphics/gnuplot/default.nix
@@ -53,7 +53,11 @@ in
 
   CXXFLAGS = lib.optionalString (stdenv.isDarwin && withQt) "-std=c++11";
 
-  postInstall = lib.optionalString withX ''
+  postInstall = lib.optionalString (withQt && withX) ''
+    # Ensure that wrapProgram uses makeShellWrapper rather than makeBinaryWrapper
+    # brought in by wrapQtAppsHook. Only makeShellWrapper supports --run.
+    makeWrapper() { makeShellWrapper "$@"; }
+  '' + lib.optionalString withX ''
     wrapProgram $out/bin/gnuplot \
        --prefix PATH : '${gnused}/bin' \
        --prefix PATH : '${coreutils}/bin' \
