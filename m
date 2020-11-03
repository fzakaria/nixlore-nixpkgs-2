From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/37] gtk-doc: no need to clear Python from propagated-build-inputs anymore
Date: Tue, 03 Nov 2020 11:05:40 +0000
Message-ID: <102613.patch.e902845b60bd@nixpkgs.nixlore.dev>
In-Reply-To: <102613@nixpkgs.nixlore.dev>
References: <102613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102613/commits/e902845b60bd0edcbb4247f6ddc66ea6ae7da2af
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

since its no longer propagated.
---
 pkgs/development/tools/documentation/gtk-doc/default.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/development/tools/documentation/gtk-doc/default.nix b/pkgs/development/tools/documentation/gtk-doc/default.nix
index 98c3302089e5..0c7a79faee07 100644
--- a/pkgs/development/tools/documentation/gtk-doc/default.nix
+++ b/pkgs/development/tools/documentation/gtk-doc/default.nix
@@ -62,12 +62,6 @@ python3.pkgs.buildPythonApplication rec {
   doCheck = false; # requires a lot of stuff
   doInstallCheck = false; # fails
 
-  postFixup = ''
-    # Do not propagate Python
-    substituteInPlace $out/nix-support/propagated-build-inputs \
-      --replace "${python3}" ""
-  '';
-
   # find: ‘...-gtk-doc-1.32/lib/python3.8/site-packages’: No such file or directory
   # https://github.com/NixOS/nixpkgs/pull/90208#issuecomment-644051108
   dontUsePythonRecompileBytecode = true;
