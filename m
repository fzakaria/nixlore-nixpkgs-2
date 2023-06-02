From: "michaelBelsanti" <quasigod-io@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tuifimanager: 2.3.4 -> 3.0.0
Date: Fri, 02 Jun 2023 18:41:01 +0000
Message-ID: <235635.patch.5b482ad5b283@nixpkgs.nixlore.dev>
In-Reply-To: <235635@nixpkgs.nixlore.dev>
References: <235635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235635/commits/5b482ad5b2837872ae2370a46bdf17ebab6a7a9d
X-GitHub-Login: michaelBelsanti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../file-managers/tuifimanager/default.nix    | 31 ++++++++++++-------
 1 file changed, 20 insertions(+), 11 deletions(-)

diff --git a/pkgs/applications/file-managers/tuifimanager/default.nix b/pkgs/applications/file-managers/tuifimanager/default.nix
index e9bb2b3e8064..8bb7024793b1 100644
--- a/pkgs/applications/file-managers/tuifimanager/default.nix
+++ b/pkgs/applications/file-managers/tuifimanager/default.nix
@@ -1,15 +1,18 @@
-{ lib, python3Packages, fetchFromGitHub }:
+{ lib
+, python3
+, fetchFromGitHub
+}:
 
-python3Packages.buildPythonApplication rec {
-  pname = "tuifimanager";
-  version = "2.3.4";
-  format = "setuptools";
+python3.pkgs.buildPythonApplication rec {
+  pname = "tuifi-manager";
+  version = "3.0.0";
+  format = "pyproject";
 
   src = fetchFromGitHub {
-    repo = pname;
     owner = "GiorgosXou";
+    repo = "TUIFIManager";
     rev = "v.${version}";
-    hash = "sha256-KJYPpeBALyg6Gd1GQgJbvGdJbAT47qO9FnSH7GhO4oQ=";
+    hash = "sha256-ahZUm+FkAaM4I6FfSa/Oej+lMux8avw8LxzzGqTpuH8=";
   };
 
   postPatch = ''
@@ -17,11 +20,16 @@ python3Packages.buildPythonApplication rec {
       --replace "Send2Trash == 1.8.0" "Send2Trash >= 1.8.0"
   '';
 
-  propagatedBuildInputs = with python3Packages; [ unicurses send2trash ];
-  pythonImportsCheck = [ "TUIFIManager" ];
+  nativeBuildInputs = [
+    python3.pkgs.setuptools
+    python3.pkgs.setuptools-scm
+  ];
 
-  # Tests currently cause build to fail
-  doCheck = false;
+  propagatedBuildInputs = with python3.pkgs; [
+    send2trash
+    unicurses
+  ];
+  pythonImportsCheck = [ "TUIFIManager" ];
 
   meta = with lib; {
     description = "A cross-platform terminal-based termux-oriented file manager";
@@ -31,6 +39,7 @@ python3Packages.buildPythonApplication rec {
       attempt to get more attention to the Uni-Curses project.
     '';
     homepage = "https://github.com/GiorgosXou/TUIFIManager";
+    changelog = "https://github.com/GiorgosXou/TUIFIManager/blob/${src.rev}/CHANGELOG.md";
     license = licenses.gpl3Only;
     maintainers = with maintainers; [ michaelBelsanti ];
     mainProgram = "tuifi";
