From: "yswtrue" <a365039311@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] add clash-verge out-box tun support
Date: Sun, 26 Mar 2023 18:24:45 +0000
Message-ID: <223287.patch.2cd2eb55b651@nixpkgs.nixlore.dev>
In-Reply-To: <223287@nixpkgs.nixlore.dev>
References: <223287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223287/commits/2cd2eb55b651a67761e287ffe577f4904bb0264e
X-GitHub-Login: yswtrue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/clash-verge.nix | 44 ++++++++++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 nixos/modules/programs/clash-verge.nix

diff --git a/nixos/modules/programs/clash-verge.nix b/nixos/modules/programs/clash-verge.nix
new file mode 100644
index 000000000000..f77fd8e2e54a
--- /dev/null
+++ b/nixos/modules/programs/clash-verge.nix
@@ -0,0 +1,44 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+let
+  cfg = config.programs.clash-verge;
+
+  clash-verge-package = pkgs.clash-verge.overrideAttrs (finalAttrs: previousAttrs: {
+    installPhase = ''
+      runHook preInstall
+      mv usr $out
+      mv $out/bin/clash-meta $out/bin/clash-meta-origin
+      mv $out/bin/clash $out/bin/clash-origin
+      ln -s /run/wrappers/bin/clash-meta $out/bin/clash-meta
+      ln -s /run/wrappers/bin/clash $out/bin/clash
+      runHook postInstall
+    '';
+  });
+in
+{
+  # interface
+  options.programs.clash-verge = {
+    enable = mkEnableOption (lib.mdDoc "clash-verge");
+  };
+
+  # implementation
+
+  config = mkIf cfg.enable {
+    assertions = [
+    ];
+    security.wrappers.clash-meta = {
+      source = "${clash-verge-package.out}/bin/clash-meta-origin";
+      capabilities = "cap_net_bind_service,cap_net_admin=+ep";
+      owner = "root";
+      group = "root";
+    };
+    security.wrappers.clash = {
+      source = "${clash-verge-package.out}/bin/clash-meta-origin";
+      capabilities = "cap_net_bind_service,cap_net_admin=+ep";
+      owner = "root";
+      group = "root";
+    };
+    environment.systemPackages = [ clash-verge-package ];
+  };
+}
