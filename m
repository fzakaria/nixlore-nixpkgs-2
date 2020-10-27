From: =?utf-8?q?Dominik_Xaver_H=C3=B6rl?= <hoe.dom@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/cabal-install: init
Date: Tue, 27 Oct 2020 16:10:52 +0000
Message-ID: <101860.patch.c43c3ac96092@nixpkgs.nixlore.dev>
In-Reply-To: <101860@nixpkgs.nixlore.dev>
References: <101860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101860/commits/c43c3ac9609279e2a265a25c17f4eb20fa5fa408
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix            |  1 +
 nixos/modules/programs/cabal-install.nix | 42 ++++++++++++++++++++++++
 2 files changed, 43 insertions(+)
 create mode 100644 nixos/modules/programs/cabal-install.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index aa3b71a61241..e5c243f64af9 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -106,6 +106,7 @@
   ./programs/bash-my-aws.nix
   ./programs/bcc.nix
   ./programs/browserpass.nix
+  ./programs/cabal-install.nix
   ./programs/captive-browser.nix
   ./programs/ccache.nix
   ./programs/cdemu.nix
diff --git a/nixos/modules/programs/cabal-install.nix b/nixos/modules/programs/cabal-install.nix
new file mode 100644
index 000000000000..0d124c4c9a03
--- /dev/null
+++ b/nixos/modules/programs/cabal-install.nix
@@ -0,0 +1,42 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  cfg = config.programs.cabal-install;
+
+  cabal-exec-deps = [
+    pkgs.binutils-unwrapped
+    pkgs.gnutar
+  ];
+  cabal-install-wrapper = pkgs.stdenv.mkDerivation {
+      inherit (pkgs.cabal-install) pname version;
+      nativeBuildInputs = [ pkgs.makeWrapper ];
+      buildCommand = ''
+        makeWrapper ${pkgs.cabal-install}/bin/cabal $out/bin/cabal \
+          --prefix PATH : ${lib.makeBinPath cabal-exec-deps}
+      '';
+    };
+in {
+
+  meta.maintainers = [ maintainers.xaverdh ];
+
+  options = {
+    programs.cabal-install = {
+      enable = mkOption {
+        default = false;
+        type = types.bool;
+        description = ''
+          Put a cabal-install wrapper binary into PATH, with
+          its runtime dependencies in place.
+        '';
+      };
+    };
+  };
+
+  config = mkIf cfg.enable {
+    environment.systemPackages = [ cabal-install-wrapper ];
+  };
+
+}
+
