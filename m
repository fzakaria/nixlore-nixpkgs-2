From: "xrelkd" <46590321+xrelkd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] valo: init at 0.2.2
Date: Thu, 20 Aug 2020 19:28:38 +0000
Message-ID: <95871.patch.6b01cdd32d02@nixpkgs.nixlore.dev>
In-Reply-To: <95871@nixpkgs.nixlore.dev>
References: <95871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95871/commits/6b01cdd32d025615c78e12fafb4becc4e82ccae8
X-GitHub-Login: xrelkd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix           |  1 +
 nixos/modules/programs/valo.nix         | 26 ++++++++++++++++++++
 pkgs/os-specific/linux/valo/default.nix | 32 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |  2 ++
 4 files changed, 61 insertions(+)
 create mode 100644 nixos/modules/programs/valo.nix
 create mode 100644 pkgs/os-specific/linux/valo/default.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 522a7992919c..467163734543 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -164,6 +164,7 @@
   ./programs/tsm-client.nix
   ./programs/udevil.nix
   ./programs/usbtop.nix
+  ./programs/valo.nix
   ./programs/venus.nix
   ./programs/vim.nix
   ./programs/wavemon.nix
diff --git a/nixos/modules/programs/valo.nix b/nixos/modules/programs/valo.nix
new file mode 100644
index 000000000000..ff4ea2bc7d94
--- /dev/null
+++ b/nixos/modules/programs/valo.nix
@@ -0,0 +1,26 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  cfg = config.programs.valo;
+
+in
+{
+  options = {
+    programs.valo = {
+      enable = mkOption {
+        default = false;
+        type = types.bool;
+        description = ''
+          Whether to install Valo backlight control command.
+        '';
+      };
+    };
+  };
+
+  config = mkIf cfg.enable {
+    environment.systemPackages = [ pkgs.valo ];
+    security.wrappers.valo.source = "${pkgs.valo.out}/bin/valo";
+  };
+}
diff --git a/pkgs/os-specific/linux/valo/default.nix b/pkgs/os-specific/linux/valo/default.nix
new file mode 100644
index 000000000000..00e08323a17f
--- /dev/null
+++ b/pkgs/os-specific/linux/valo/default.nix
@@ -0,0 +1,32 @@
+{ lib, fetchFromGitHub, installShellFiles, rustPlatform }:
+
+rustPlatform.buildRustPackage rec {
+  pname = "valo";
+  version = "0.2.2";
+
+  src = fetchFromGitHub {
+    owner = "xrelkd";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "1n4rshhcwj5jd9wfadnvvnn6adqi747shj04snjizx1lqdyz5js9";
+  };
+
+  cargoSha256 = "1g9n7nxgasf8bw5iqpk87bhfxc0642ri16dnn12ha18917kng63z";
+
+  postInstall = ''
+    installShellCompletion --bash --name valo      completions/bash-completion/completions/valo
+    installShellCompletion --fish --name valo.fish completions/fish/completions/valo.fish
+    installShellCompletion --zsh  --name _valo     completions/zsh/site-functions/_valo
+  '';
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  meta = with lib; {
+    description =
+      "A Program to Control Backlights (and other Hardware Lights) in GNU/Linux";
+    homepage = https://github.com/xrelkd/valo;
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ xrelkd ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5b0985e78393..dd91aa5dc148 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18267,6 +18267,8 @@ in
 
   v4l-utils = qt5.callPackage ../os-specific/linux/v4l-utils { };
 
+  valo = callPackage ../os-specific/linux/valo { };
+
   vndr = callPackage ../development/tools/vndr { };
 
   windows = callPackages ../os-specific/windows {};
