From: "aiotter" <git@aiotter.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] ble.sh: refactor
Date: Mon, 18 Jul 2022 15:17:34 +0000
Message-ID: <181963.patch.7da3f228c483@nixpkgs.nixlore.dev>
In-Reply-To: <181963@nixpkgs.nixlore.dev>
References: <181963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181963/commits/7da3f228c483fc7b53a988cd00203bbb330b60f0
X-GitHub-Login: aiotter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Follow more standard approach
---
 pkgs/shells/bash/ble.sh/default.nix | 23 ++++++++++++++---------
 1 file changed, 14 insertions(+), 9 deletions(-)

diff --git a/pkgs/shells/bash/ble.sh/default.nix b/pkgs/shells/bash/ble.sh/default.nix
index 28193ea123e7..08191ae28693 100644
--- a/pkgs/shells/bash/ble.sh/default.nix
+++ b/pkgs/shells/bash/ble.sh/default.nix
@@ -1,27 +1,32 @@
-{ lib, stdenv, git, fetchgit }:
+{ lib, stdenvNoCC, fetchgit, git, runtimeShell }:
 
-stdenv.mkDerivation {
+stdenvNoCC.mkDerivation {
   name = "ble.sh";
   version = "0.3.3";
 
-  nativeBuildInputs = [ git ];
-
   src = fetchgit {
     url = "https://github.com/akinomyoga/ble.sh.git";
     rev = "refs/tags/v0.3.3";
     hash = "sha256-Gfo2S1t5Kdy+8TEDS4M5yhyRShvzQIljdE0MQK1CL+4=";
     fetchSubmodules = true;
+    leaveDotGit = true;
   };
 
+  nativeBuildInputs = [ git ];
+
   doCheck = true;
 
+  installFlags = [ "INSDIR=$(out)/share" ];
   postInstall = ''
     mkdir -p "$out/bin"
-    echo 'source "$(dirname "$BASH_SOURCE")/../share/ble.sh"' >"$out/bin/ble.sh"
-    chmod +x "$out/bin/ble.sh"
-    '';
-
-  makeFlags = [ "INSDIR=$(out)/share" ];
+    cat <<SCRIPT > "$out/bin/ble.sh-share"
+    #!${runtimeShell}
+    # Run this script to find the ble.sh shared folder
+    # where all the shell scripts are living.
+    echo "$out/share/ble.sh"
+    SCRIPT
+    chmod +x "$out/bin/ble.sh-share"
+  '';
 
   meta = with lib; {
     homepage = "https://github.com/akinomyoga/ble.sh";
