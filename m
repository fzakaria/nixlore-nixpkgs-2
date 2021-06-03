From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "nixos/containers: add storage.conf"
Date: Thu, 03 Jun 2021 03:35:34 +0000
Message-ID: <125455.patch.68fac3f85e2e@nixpkgs.nixlore.dev>
In-Reply-To: <125455@nixpkgs.nixlore.dev>
References: <125455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125455/commits/68fac3f85e2ea50bfce0c2f62f1920236e6af0b0
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This file requires some defaults to be set otherwise podman, etc errors.
It also broke the podman nixos tests.

This reverts commit 7a4de9a9839617f62874df57f31bc77d708604bc.
---
 nixos/modules/virtualisation/containers.nix | 9 ---------
 1 file changed, 9 deletions(-)

diff --git a/nixos/modules/virtualisation/containers.nix b/nixos/modules/virtualisation/containers.nix
index 22f417e155a8..45d4f877ae5b 100644
--- a/nixos/modules/virtualisation/containers.nix
+++ b/nixos/modules/virtualisation/containers.nix
@@ -65,12 +65,6 @@ in
       '';
     };
 
-    storage.settings = mkOption {
-      type = toml.type;
-      default = {};
-      description = "storage.conf configuration";
-    };
-
     registries = {
       search = mkOption {
         type = types.listOf types.str;
@@ -135,9 +129,6 @@ in
     environment.etc."containers/containers.conf".source =
       toml.generate "containers.conf" cfg.containersConf.settings;
 
-    environment.etc."containers/storage.conf".source =
-      toml.generate "storage.conf" cfg.storage.settings;
-
     environment.etc."containers/registries.conf".source = toml.generate "registries.conf" {
       registries = lib.mapAttrs (n: v: { registries = v; }) cfg.registries;
     };
