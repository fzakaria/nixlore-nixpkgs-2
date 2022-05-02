From: "D Anzorge" <d.anzorge@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] streamlink: 3.2.0 -> 4.1.0
Date: Mon, 02 May 2022 01:25:59 +0000
Message-ID: <171179.patch.49db11a0fe3f@nixpkgs.nixlore.dev>
In-Reply-To: <171179@nixpkgs.nixlore.dev>
References: <171179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171179/commits/49db11a0fe3f847e6b0c6960611dc0fad4b91629
X-GitHub-Login: DeeUnderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelogs:
- https://github.com/streamlink/streamlink/releases/tag/4.0.0
- https://github.com/streamlink/streamlink/releases/tag/4.0.1
- https://github.com/streamlink/streamlink/releases/tag/4.1.0

Streamlink switched to the pyproject format in 4.0.0
---
 pkgs/applications/video/streamlink/default.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/video/streamlink/default.nix b/pkgs/applications/video/streamlink/default.nix
index 415790b4c11c..8e15e79a7f97 100644
--- a/pkgs/applications/video/streamlink/default.nix
+++ b/pkgs/applications/video/streamlink/default.nix
@@ -6,13 +6,15 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "streamlink";
-  version = "3.2.0";
+  version = "4.1.0";
 
   src = python3Packages.fetchPypi {
     inherit pname version;
-    sha256 = "sha256-l3DS2DhExTeKc+FBMNy3YKvIVlZsqgpB/FuXoN7V2SY=";
+    sha256 = "sha256-C0ks9IzxyPEq3BEuQt9QSFcIg2PwNvQAvJMw+A/wCJM=";
   };
 
+  format = "pyproject";
+
   checkInputs = with python3Packages; [
     pytestCheckHook
     mock
@@ -20,6 +22,10 @@ python3Packages.buildPythonApplication rec {
     freezegun
   ];
 
+  nativeBuildInputs = with python3Packages; [
+    versioningit
+  ];
+
   propagatedBuildInputs = (with python3Packages; [
     isodate
     lxml
