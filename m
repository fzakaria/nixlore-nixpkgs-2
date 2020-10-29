From: "Christopher Snowhill" <kode54@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode: Fix "Save as Admin" #49643
Date: Thu, 29 Oct 2020 08:52:23 +0000
Message-ID: <102010.patch.220ef44720fb@nixpkgs.nixlore.dev>
In-Reply-To: <102010@nixpkgs.nixlore.dev>
References: <102010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102010/commits/220ef44720fbbbb6f7a7ba13525862eb7c1a1d57
X-GitHub-Login: kode54
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/generic.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vscode/generic.nix b/pkgs/applications/editors/vscode/generic.nix
index d0933905bcd1..ee62f9cfce31 100644
--- a/pkgs/applications/editors/vscode/generic.nix
+++ b/pkgs/applications/editors/vscode/generic.nix
@@ -1,7 +1,7 @@
 { stdenv, lib, makeDesktopItem
 , unzip, libsecret, libXScrnSaver, wrapGAppsHook
 , gtk2, atomEnv, at-spi2-atk, autoPatchelfHook
-, systemd, fontconfig, libdbusmenu
+, systemd, fontconfig, libdbusmenu, bash, nodePackages
 
 # Attributes inherit from specific versions
 , version, src, meta, sourceRoot
@@ -69,6 +69,16 @@ in
     dontBuild = true;
     dontConfigure = true;
 
+    patchPhase =
+      if system != "x86_64-darwin" then ''
+        ${nodePackages.asar}/bin/asar extract ./resources/app/node_modules.asar tmp
+        # use Nix(OS) paths
+        sed -i "s|/usr/bin/pkexec|/usr/bin/pkexec', '/run/wrappers/bin/pkexec|" tmp/sudo-prompt/index.js
+        sed -i 's|/bin/bash|${bash}/bin/bash|' tmp/sudo-prompt/index.js
+        ${nodePackages.asar}/bin/asar pack tmp ./resources/app/node_modules.asar
+        rm -rf tmp
+      '' else '''';
+
     installPhase =
       if system == "x86_64-darwin" then ''
         mkdir -p "$out/Applications/${longName}.app" $out/bin
