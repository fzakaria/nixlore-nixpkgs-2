From: "pacien" <pacien.trangirard@pacien.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Revert "nixos-containers: Add support for custom nixpkgs argument"
Date: Fri, 22 May 2020 18:14:21 +0000
Message-ID: <88619.patch.8d22d0f43af3@nixpkgs.nixlore.dev>
In-Reply-To: <88619@nixpkgs.nixlore.dev>
References: <88619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88619/commits/8d22d0f43af37842086beb9036ec6f6d3c55d612
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The referred changeset broke overlays inside NixOS containers.
See nixos/tests/containers-nixpkgs-overlays.nix.

This reverts commit aa72037b063f6d3e0335f13fa0aed9a65fada4cb.
---
 nixos/modules/virtualisation/containers.nix | 18 +--------
 nixos/tests/all-tests.nix                   |  1 -
 nixos/tests/containers-custom-pkgs.nix      | 42 ---------------------
 3 files changed, 2 insertions(+), 59 deletions(-)
 delete mode 100644 nixos/tests/containers-custom-pkgs.nix

diff --git a/nixos/modules/virtualisation/containers.nix b/nixos/modules/virtualisation/containers.nix
index dc29e45b8c8f..02de5801da25 100644
--- a/nixos/modules/virtualisation/containers.nix
+++ b/nixos/modules/virtualisation/containers.nix
@@ -463,15 +463,10 @@ in
                 A specification of the desired configuration of this
                 container, as a NixOS module.
               '';
-              type = let
-                confPkgs = if config.pkgs == null then pkgs else config.pkgs;
-              in lib.mkOptionType {
+              type = lib.mkOptionType {
                 name = "Toplevel NixOS config";
-                merge = loc: defs: (import (confPkgs.path + "/nixos/lib/eval-config.nix") {
+                merge = loc: defs: (import ../../lib/eval-config.nix {
                   inherit system;
-                  pkgs = confPkgs;
-                  baseModules = import (confPkgs.path + "/nixos/modules/module-list.nix");
-                  inherit (confPkgs) lib;
                   modules =
                     let
                       extraConfig = {
@@ -520,15 +515,6 @@ in
               '';
             };
 
-            pkgs = mkOption {
-              type = types.nullOr types.attrs;
-              default = null;
-              example = literalExample "pkgs";
-              description = ''
-                Customise which nixpkgs to use for this container.
-              '';
-            };
-
             ephemeral = mkOption {
               type = types.bool;
               default = false;
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 3977006c43cd..c16fbac05041 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -51,7 +51,6 @@ in
   codimd = handleTest ./codimd.nix {};
   consul = handleTest ./consul.nix {};
   containers-bridge = handleTest ./containers-bridge.nix {};
-  containers-custom-pkgs.nix = handleTest ./containers-custom-pkgs.nix {};
   containers-nixpkgs-overlays.nix = handleTest ./containers-nixpkgs-overlays.nix {};
   containers-ephemeral = handleTest ./containers-ephemeral.nix {};
   containers-extra_veth = handleTest ./containers-extra_veth.nix {};
diff --git a/nixos/tests/containers-custom-pkgs.nix b/nixos/tests/containers-custom-pkgs.nix
deleted file mode 100644
index 397a4a905e6d..000000000000
--- a/nixos/tests/containers-custom-pkgs.nix
+++ /dev/null
@@ -1,42 +0,0 @@
-# Test for NixOS' container support.
-
-import ./make-test-python.nix ({ pkgs, lib, ...} : let
-
-  customPkgs = pkgs // {
-    hello = pkgs.hello.overrideAttrs(old: {
-      name = "custom-hello";
-    });
-  };
-
-in {
-  name = "containers-hosts";
-  meta = with lib.maintainers; {
-    maintainers = [ adisbladis ];
-  };
-
-  machine =
-    { ... }:
-    {
-      virtualisation.memorySize = 256;
-      virtualisation.vlans = [];
-
-      containers.simple = {
-        autoStart = true;
-        pkgs = customPkgs;
-        config = {pkgs, config, ... }: {
-          environment.systemPackages = [
-            pkgs.hello
-          ];
-        };
-      };
-
-    };
-
-  testScript = ''
-    start_all()
-    machine.wait_for_unit("default.target")
-    machine.succeed(
-        "test $(nixos-container run simple -- readlink -f /run/current-system/sw/bin/hello) = ${customPkgs.hello}/bin/hello"
-    )
-  '';
-})
