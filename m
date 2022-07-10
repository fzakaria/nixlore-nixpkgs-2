From: "D Anzorge" <d.anzorge@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] streamlink: 3.2.0 -> 5.0.1
Date: Sun, 10 Jul 2022 02:19:57 +0000
Message-ID: <180910.patch.2034a3da5a01@nixpkgs.nixlore.dev>
In-Reply-To: <180910@nixpkgs.nixlore.dev>
References: <180910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180910/commits/2034a3da5a0107070fc420bcce04c3de39d74892
X-GitHub-Login: DeeUnderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelogs:
- https://github.com/streamlink/streamlink/releases/tag/4.0.0
- https://github.com/streamlink/streamlink/releases/tag/4.0.1
- https://github.com/streamlink/streamlink/releases/tag/4.1.0
- https://github.com/streamlink/streamlink/releases/tag/4.2.0
- https://github.com/streamlink/streamlink/releases/tag/4.3.0
- https://github.com/streamlink/streamlink/releases/tag/5.0.0
- https://github.com/streamlink/streamlink/releases/tag/5.0.1

Streamlink switched to the pyproject format in 4.0.0
---
 pkgs/applications/video/streamlink/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/video/streamlink/default.nix b/pkgs/applications/video/streamlink/default.nix
index 415790b4c11c..9f2487734f02 100644
--- a/pkgs/applications/video/streamlink/default.nix
+++ b/pkgs/applications/video/streamlink/default.nix
@@ -6,11 +6,12 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "streamlink";
-  version = "3.2.0";
+  version = "5.0.1";
+  format = "pyproject";
 
   src = python3Packages.fetchPypi {
     inherit pname version;
-    sha256 = "sha256-l3DS2DhExTeKc+FBMNy3YKvIVlZsqgpB/FuXoN7V2SY=";
+    hash = "sha256-PKRioPBhTV6i3ckQgcKuhQFmpBvUQE4o3FLej8qx4mM=";
   };
 
   checkInputs = with python3Packages; [
@@ -20,6 +21,10 @@ python3Packages.buildPythonApplication rec {
     freezegun
   ];
 
+  nativeBuildInputs = with python3Packages; [
+    versioningit
+  ];
+
   propagatedBuildInputs = (with python3Packages; [
     isodate
     lxml
