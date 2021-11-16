From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nodePackages.node2nix: backport patch to reduce derivation sizes
Date: Tue, 16 Nov 2021 14:19:19 +0000
Message-ID: <142319.c970319439@nixpkgs.nixlore.dev>
In-Reply-To: <142319@nixpkgs.nixlore.dev>
References: <142319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142319#issuecomment-970319439
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I mean to remove it from the node-env.nix and the node.nix

```
❯ git diff | cat
diff --git a/pkgs/servers/zigbee2mqtt/node-env.nix b/pkgs/servers/zigbee2mqtt/node-env.nix
index 1d21b22f873..9af216ad1df 100644
--- a/pkgs/servers/zigbee2mqtt/node-env.nix
+++ b/pkgs/servers/zigbee2mqtt/node-env.nix
@@ -1,6 +1,6 @@
 # This file originates from node2nix

-{lib, stdenv, nodejs, python2, util-linux, libtool, runCommand, writeTextFile, writeShellScript}:
+{lib, stdenv, nodejs, python2, util-linux, libtool, runCommand, writeTextFile}:

 let
   python = if nodejs ? python then nodejs.python else python2;
diff --git a/pkgs/servers/zigbee2mqtt/node.nix b/pkgs/servers/zigbee2mqtt/node.nix
index 7cef1ef8cfe..0769168a78f 100644
--- a/pkgs/servers/zigbee2mqtt/node.nix
+++ b/pkgs/servers/zigbee2mqtt/node.nix
@@ -6,7 +6,7 @@

 let
   nodeEnv = import ./node-env.nix {
-    inherit (pkgs) lib stdenv python2 util-linux runCommand writeTextFile writeShellScript;
+    inherit (pkgs) lib stdenv python2 util-linux runCommand writeTextFile;
     inherit nodejs;
     libtool = if pkgs.stdenv.isDarwin then pkgs.darwin.cctools else null;
   };
❯ nix-instantiate --argstr system x86_64-linux -A zigbee2mqtt
warning: you did not specify '--add-root'; the result might be removed by the garbage collector
/nix/store/cq5w0nbpivwmhy4fgf562w4276ghpvlg-node_zigbee2mqtt-1.16.2.drv
```
