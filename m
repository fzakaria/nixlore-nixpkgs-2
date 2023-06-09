From: "ahirner" <a.hirner@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] micromamba: 1.2.0 -> 1.4.4
Date: Fri, 09 Jun 2023 04:30:32 +0000
Message-ID: <236780.patch.94a367224c1e@nixpkgs.nixlore.dev>
In-Reply-To: <236780@nixpkgs.nixlore.dev>
References: <236780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236780/commits/94a367224c1e3b412002cd30f190a1ec2d643104
X-GitHub-Login: ahirner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* update src
* remove termcolor build dep: https://github.com/mamba-org/mamba/pull/2085
---
 pkgs/tools/package-management/micromamba/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/package-management/micromamba/default.nix b/pkgs/tools/package-management/micromamba/default.nix
index 5844044dc337..b60edf0b0426 100644
--- a/pkgs/tools/package-management/micromamba/default.nix
+++ b/pkgs/tools/package-management/micromamba/default.nix
@@ -14,7 +14,6 @@
 , python3
 , reproc
 , spdlog
-, termcolor
 , tl-expected
 }:
 
@@ -36,13 +35,13 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "micromamba";
-  version = "1.2.0";
+  version = "1.4.4";
 
   src = fetchFromGitHub {
     owner = "mamba-org";
     repo = "mamba";
     rev = "micromamba-" + version;
-    sha256 = "sha256-KGlH5i/lI6c1Jj1ttAOrip8BKECaea5D202TJMcFDmM=";
+    hash = "sha256-Z6hED0fiXzEKpVm8tUBR9ynqWCvHGXkXHzAXbbWlq9Y=";
   };
 
   nativeBuildInputs = [ cmake ];
@@ -57,7 +56,6 @@ stdenv.mkDerivation rec {
     libsolv'
     reproc
     spdlog
-    termcolor
     ghc_filesystem
     python3
     tl-expected
