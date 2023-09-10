From: "Ryan Mulligan" <ryan@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-manual
Date: Sun, 10 Sep 2023 15:34:04 +0000
Message-ID: <254434.patch.011de333f356@nixpkgs.nixlore.dev>
In-Reply-To: <254434@nixpkgs.nixlore.dev>
References: <254434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254434/commits/011de333f356d4a486e2e629285a3f02851270a8
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/installation/installing.chapter.md |   8 +-
 .../nix/nixos-manual-mmdoc-watch/default.nix  |  19 +++
 pkgs/tools/nix/nixos-manual-mmdoc/default.nix |  16 +++
 pkgs/tools/nix/nixos-manual-mmdoc/toc.md      | 120 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   3 +
 5 files changed, 162 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/tools/nix/nixos-manual-mmdoc-watch/default.nix
 create mode 100644 pkgs/tools/nix/nixos-manual-mmdoc/default.nix
 create mode 100644 pkgs/tools/nix/nixos-manual-mmdoc/toc.md

diff --git a/nixos/doc/manual/installation/installing.chapter.md b/nixos/doc/manual/installation/installing.chapter.md
index 815bcc071cd9..ec2dbd3d6114 100644
--- a/nixos/doc/manual/installation/installing.chapter.md
+++ b/nixos/doc/manual/installation/installing.chapter.md
@@ -537,7 +537,7 @@ shows a typical sequence of commands for installing NixOS on an empty hard
 drive (here `/dev/sda`). [Example: NixOS Configuration](#ex-config) shows a
 corresponding configuration Nix expression.
 
-::: {#ex-partition-scheme-MBR .example}
+::: {.example #ex-partition-scheme-MBR}
 ### Example partition schemes for NixOS on `/dev/sda` (MBR)
 ```ShellSession
 # parted /dev/sda -- mklabel msdos
@@ -546,7 +546,7 @@ corresponding configuration Nix expression.
 ```
 :::
 
-::: {#ex-partition-scheme-UEFI .example}
+::: {.example #ex-partition-scheme-UEFI}
 ### Example partition schemes for NixOS on `/dev/sda` (UEFI)
 ```ShellSession
 # parted /dev/sda -- mklabel gpt
@@ -557,7 +557,7 @@ corresponding configuration Nix expression.
 ```
 :::
 
-::: {#ex-install-sequence .example}
+::: {.example #ex-install-sequence}
 ### Commands for Installing NixOS on `/dev/sda`
 
 With a partitioned disk.
@@ -577,7 +577,7 @@ With a partitioned disk.
 ```
 :::
 
-::: {#ex-config .example}
+::: {.example #ex-config}
 ### Example: NixOS Configuration
 ```ShellSession
 { config, pkgs, ... }: {
diff --git a/pkgs/tools/nix/nixos-manual-mmdoc-watch/default.nix b/pkgs/tools/nix/nixos-manual-mmdoc-watch/default.nix
new file mode 100644
index 000000000000..201093567a2e
--- /dev/null
+++ b/pkgs/tools/nix/nixos-manual-mmdoc-watch/default.nix
@@ -0,0 +1,19 @@
+{ writeScriptBin, python3, entr } :
+let
+  np-build = writeScriptBin "np-build" ''
+    nix build .#nixos-manual-mmdoc -L
+  '';
+in
+writeScriptBin "nixpkgs-manual-mmdoc-watch" ''
+  killbg() {
+  for p in "''${pids[@]}" ; do
+  kill "$p";
+  done
+  }
+  trap killbg EXIT
+  pids=()
+  ${python3}/bin/python -m http.server --directory ./result &
+  pids+=($!)
+  trap exit SIGINT
+  while true; do find nixos/doc pkgs/tools/nix/nixos-manual-mmdoc/ | ${entr}/bin/entr -cd ${np-build}/bin/np-build; done
+''
diff --git a/pkgs/tools/nix/nixos-manual-mmdoc/default.nix b/pkgs/tools/nix/nixos-manual-mmdoc/default.nix
new file mode 100644
index 000000000000..ca509ba29b74
--- /dev/null
+++ b/pkgs/tools/nix/nixos-manual-mmdoc/default.nix
@@ -0,0 +1,16 @@
+{ stdenvNoCC, mmdoc }:
+
+stdenvNoCC.mkDerivation rec {
+  name = "nixos-minimal-manual";
+
+  src = builtins.filterSource (path: type: type == "directory" || builtins.match ".*\.md" path == [] || builtins.match ".*\.dot" path == []) ../../../../nixos/doc/manual;
+
+  phases = [ "buildPhase" ];
+
+  buildPhase = ''
+    cp -r $src doc
+    chmod -R u+w doc
+    cp ${./toc.md} doc/toc.md
+    ${mmdoc}/bin/mmdoc nixos doc $out
+  '';
+}
diff --git a/pkgs/tools/nix/nixos-manual-mmdoc/toc.md b/pkgs/tools/nix/nixos-manual-mmdoc/toc.md
new file mode 100644
index 000000000000..fa3f1b269281
--- /dev/null
+++ b/pkgs/tools/nix/nixos-manual-mmdoc/toc.md
@@ -0,0 +1,120 @@
+# NixOS Manual
+
+Version 23.11pre
+
+* [](#preface)
+* Installation
+  * [](#sec-obtaining)
+  * [](#sec-installation)
+    * [](#sec-booting-from-usb)
+    * [](#sec-booting-from-pxe)
+    * [](#sec-booting-via-kexec)
+    * [](#sec-installing-virtualbox-guest)
+    * [](#sec-installing-from-other-distro)
+    * [](#sec-installing-behind-proxy)
+* [](#ch-configuration)
+  * [](#sec-configuration-syntax)
+    * [](#sec-configuration-file)
+    * [](#sec-module-abstractions)
+    * [](#sec-modularity)
+  * [](#sec-package-management)
+    * [](#sec-declarative-package-mgmt)
+    * [](#sec-ad-hoc-packages)
+  * [](#sec-user-management)
+  * [](#ch-file-systems)
+    * [](#sec-luks-file-systems)
+    * [](#sec-sshfs-file-systems)
+  * [](#sec-x11)
+  * [](#sec-wayland)
+  * [](#sec-gpu-accel)
+  * [](#sec-xfce)
+  * [](#sec-networking)
+    * [](#sec-networkmanager)
+    * [](#sec-ssh)
+    * [](#sec-ipv4)
+    * [](#sec-ipv6)
+    * [](#sec-firewall)
+    * [](#sec-wireless)
+    * [](#ad-hoc-network-config)
+    * [](#sec-rename-ifs)
+  * [](#sec-kernel-config)
+  * [](#module-services-subversion)
+  * MODULE_CHAPTERS
+  * [](#ch-profiles)
+    * [](#sec-profile-all-hardware)
+    * [](#sec-profile-base)
+    * [](#sec-profile-clone-config)
+    * [](#sec-profile-demo)
+    * [](#sec-profile-docker-container)
+    * [](#sec-profile-graphical)
+    * [](#sec-profile-hardened)
+    * [](#sec-profile-headless)
+    * [](#sec-profile-installation-device)
+    * [](#sec-profile-minimal)
+    * [](#sec-profile-qemu-guest)
+  *[](#sec-kubernetes)
+* [](#ch-running)
+  * [](#sec-systemctl)
+  * [](#sec-rebooting)
+  * [](#sec-user-sessions)
+  * [](#sec-cgroups)
+  * [](#sec-logging)
+  * [](#sec-nix-gc)
+  * [](#ch-containers)
+    * [](#sec-imperative-containers)
+    * [](#sec-declarative-containers)
+    * [](#sec-container-networking)
+  * [](#ch-troubleshooting)
+    * [](#sec-boot-problems)
+    * [](#sec-maintenance-mode)
+    * [](#sec-rollback)
+    * [](#sec-nix-store-corruption)
+    * [](#sec-nix-network-issues)
+* [](#ch-development)
+  * [](#sec-getting-sources)
+  * [](#sec-writing-modules)
+    * [](#sec-option-declarations)
+    * [](#sec-option-types)
+    * [](#sec-option-definitions)
+    * [](#sec-assertions)
+    * [](#sec-meta-attributes)
+    * [](#sec-importing-modules)
+    * [](#sec-replace-modules)
+    * [](#sec-freeform-modules)
+    * [](#sec-settings-options)
+  * [](#sec-building-parts)
+  * [](#sec-experimental-bootspec)
+  * [](#sec-switching-systems)
+    * [](#sec-unit-handling)
+    * [](#sec-activation-script)
+  * [](#sec-writing-documentation)
+  * [](#sec-nixos-tests)
+    * [](#sec-writing-nixos-tests)
+    * [](#sec-running-nixos-tests)
+    * [](#sec-running-nixos-tests-interactively)
+    * [](#sec-linking-nixos-tests-to-packages)
+  * [](#chap-developing-the-test-driver)
+  * [](#ch-testing-installer)
+* [](#chap-contributing)
+* [](#ch-options)
+* [](#ch-release-notes)
+  * [](#sec-release-23.11)
+  * [](#sec-release-23.05)
+  * [](#sec-release-22.11)
+  * [](#sec-release-22.05)
+  * [](#sec-release-21.11)
+  * [](#sec-release-21.05)
+  * [](#sec-release-20.09)
+  * [](#sec-release-20.03)
+  * [](#sec-release-19.09)
+  * [](#sec-release-19.03)
+  * [](#sec-release-18.09)
+  * [](#sec-release-18.03)
+  * [](#sec-release-17.09)
+  * [](#sec-release-17.03)
+  * [](#sec-release-16.09)
+  * [](#sec-release-16.03)
+  * [](#sec-release-15.09)
+  * [](#sec-release-14.12)
+  * [](#sec-release-14.04)
+  * [](#sec-release-13.10)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index dd8e187dba44..c338fb97c469 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -40851,6 +40851,9 @@ with pkgs;
 
   nixos-install-tools = callPackage ../tools/nix/nixos-install-tools { };
 
+  nixos-manual-mmdoc = callPackage ../tools/nix/nixos-manual-mmdoc { };
+  nixos-manual-mmdoc-watch = callPackage ../tools/nix/nixos-manual-mmdoc-watch { };
+
   nixos-render-docs = callPackage ../tools/nix/nixos-render-docs { };
 
   nixdoc = callPackage ../tools/nix/nixdoc { };
