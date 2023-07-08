From: =?utf-8?q?Stanislav_Ochotnick=C3=BD?= <stanislav@ochotnicky.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opensnitch-ui: Add wayland support
Date: Sat, 08 Jul 2023 12:44:51 +0000
Message-ID: <242271.patch.9fc5a391e443@nixpkgs.nixlore.dev>
In-Reply-To: <242271@nixpkgs.nixlore.dev>
References: <242271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242271/commits/9fc5a391e44358f3342342a05a209114540e2835
X-GitHub-Login: sochotnicky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without this dependency opensnitch needs to be run with
QT_QPA_PLATFORM=xcb override in Wayland environments.
---
 pkgs/tools/networking/opensnitch/ui.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/tools/networking/opensnitch/ui.nix b/pkgs/tools/networking/opensnitch/ui.nix
index 3cac87bf55e9..a19020e4322e 100644
--- a/pkgs/tools/networking/opensnitch/ui.nix
+++ b/pkgs/tools/networking/opensnitch/ui.nix
@@ -1,5 +1,6 @@
 { python3Packages
 , fetchFromGitHub
+, qtwayland
 , wrapQtAppsHook
 , lib
 }:
@@ -25,6 +26,10 @@ python3Packages.buildPythonApplication rec {
     wrapQtAppsHook
   ];
 
+  buildInputs = [
+    qtwayland
+  ];
+
   propagatedBuildInputs = with python3Packages; [
     grpcio-tools
     pyqt5
