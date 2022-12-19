From: "ChemicalXandco" <32775248+ChemicalXandco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] waydroid: 1.3.3 -> 1.3.4
Date: Mon, 19 Dec 2022 10:23:36 +0000
Message-ID: <206833.patch.434ff21bfb4d@nixpkgs.nixlore.dev>
In-Reply-To: <206833@nixpkgs.nixlore.dev>
References: <206833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206833/commits/434ff21bfb4d402d1b5d210d901561f54d3cf529
X-GitHub-Login: ChemicalXandco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/waydroid.nix   | 6 +-----
 pkgs/os-specific/linux/waydroid/default.nix | 6 ++++--
 2 files changed, 5 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/virtualisation/waydroid.nix b/nixos/modules/virtualisation/waydroid.nix
index a2cfd806f322..46e5f901015d 100644
--- a/nixos/modules/virtualisation/waydroid.nix
+++ b/nixos/modules/virtualisation/waydroid.nix
@@ -56,12 +56,8 @@ in
 
       wantedBy = [ "multi-user.target" ];
 
-      unitConfig = {
-        ConditionPathExists = "/var/lib/waydroid/lxc/waydroid";
-      };
-
       serviceConfig = {
-        ExecStart = "${pkgs.waydroid}/bin/waydroid container start";
+        ExecStart = "${pkgs.waydroid}/bin/waydroid -w container start";
         ExecStop = "${pkgs.waydroid}/bin/waydroid container stop";
         ExecStopPost = "${pkgs.waydroid}/bin/waydroid session stop";
       };
diff --git a/pkgs/os-specific/linux/waydroid/default.nix b/pkgs/os-specific/linux/waydroid/default.nix
index 55630f2fad3b..d9e1ff3ce7c2 100644
--- a/pkgs/os-specific/linux/waydroid/default.nix
+++ b/pkgs/os-specific/linux/waydroid/default.nix
@@ -2,6 +2,7 @@
 , lib
 , fetchFromGitHub
 , python3Packages
+, bash
 , dnsmasq
 , gawk
 , getent
@@ -17,14 +18,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "waydroid";
-  version = "1.3.3";
+  version = "1.3.4";
   format = "other";
 
   src = fetchFromGitHub {
     owner = pname;
     repo = pname;
     rev = version;
-    sha256 = "sha256-av1kcOSViUV2jsFiTE21N6sAJIL6K+zKkpPHjx6iYVk=";
+    sha256 = "sha256-0GBob9BUwiE5cFGdK8AdwsTjTOdc+AIWqUGN/gFfOqI=";
   };
 
   propagatedBuildInputs = with python3Packages; [
@@ -49,6 +50,7 @@ python3Packages.buildPythonApplication rec {
       python3Packages.gbinder-python
       python3Packages.pygobject3
       python3Packages.pyclip
+      bash
       gawk
       kmod
       lxc
