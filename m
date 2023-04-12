From: "MGlolenstine" <mglolenstine@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shell_gpt: 0.7.3 -> 0.8.8
Date: Wed, 12 Apr 2023 04:28:10 +0000
Message-ID: <225840.patch.67e6e013d256@nixpkgs.nixlore.dev>
In-Reply-To: <225840@nixpkgs.nixlore.dev>
References: <225840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225840/commits/67e6e013d2563f9495eac1f538ef882b1a31631f
X-GitHub-Login: MGlolenstine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/shell_gpt/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/shell_gpt/default.nix b/pkgs/tools/misc/shell_gpt/default.nix
index b8b3fbb1af51..9e3000a3cf72 100644
--- a/pkgs/tools/misc/shell_gpt/default.nix
+++ b/pkgs/tools/misc/shell_gpt/default.nix
@@ -1,14 +1,15 @@
 { lib
 , python3
+, nix-update-script
 }:
 
 python3.pkgs.buildPythonApplication rec {
   pname = "shell_gpt";
-  version = "0.7.3";
+  version = "0.8.8";
 
   src = python3.pkgs.fetchPypi {
     inherit pname version;
-    sha256 = "sha256-lS8zLtsh8Uz782KJwHqifEQnWQswbCXRVIfXWAmWtvI=";
+    sha256 = "sha256-KuaSAiXlqWRhFtX4C6vibbUiq43L83pZX+yM9L7Ej68=";
   };
 
   nativeBuildInputs = with python3.pkgs; [
@@ -27,6 +28,8 @@ python3.pkgs.buildPythonApplication rec {
 
   pythonRelaxDeps = [ "requests" "rich" "distro" "typer" ];
 
+  passthru.updateScript = nix-update-script { };
+
   doCheck = false;
 
   meta = with lib; {
