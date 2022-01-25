From: "Claudio Bley" <claudio.bley@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kupfer: Pass `-s` to python instead of setting `PYTHONNOUSERSITE`
Date: Tue, 25 Jan 2022 15:15:38 +0000
Message-ID: <156724.patch.637295311945@nixpkgs.nixlore.dev>
In-Reply-To: <156724@nixpkgs.nixlore.dev>
References: <156724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156724/commits/63729531194565c979ff2ee76b75e5adce4b3afe
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/kupfer/default.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/kupfer/default.nix b/pkgs/applications/misc/kupfer/default.nix
index 47e310fb7658..65dd8de99659 100644
--- a/pkgs/applications/misc/kupfer/default.nix
+++ b/pkgs/applications/misc/kupfer/default.nix
@@ -41,10 +41,16 @@ buildPythonApplication rec {
   # see https://github.com/NixOS/nixpkgs/issues/56943 for details
   strictDeps = false;
 
+  # pass -s to python executable so the user site directory is not added to
+  # sys.path similar to setting PYTHONNOUSERSITE=1 but without passing it down
+  # to child processes
+  preBuild = ''
+    substituteInPlace bin/kupfer.in --replace "\''${PYTHON}"  "\''${PYTHON} -s"
+  '';
+
   postInstall = ''
     gappsWrapperArgs+=(
       "--prefix" "PYTHONPATH" : "${makePythonPath propagatedBuildInputs}"
-      "--set" "PYTHONNOUSERSITE" "1"
     )
   '';
 
