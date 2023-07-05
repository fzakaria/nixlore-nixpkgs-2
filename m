From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/13] nixos/*nix*: Update module impl docs and link related modules
Date: Wed, 05 Jul 2023 13:06:48 +0000
Message-ID: <241690.patch.c83ad0598b51@nixpkgs.nixlore.dev>
In-Reply-To: <241690@nixpkgs.nixlore.dev>
References: <241690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241690/commits/c83ad0598b51571b7d2f0b5343c6722f7394dde1
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something extra for the readers.
---
 nixos/modules/config/flakes.nix              | 7 +++++++
 nixos/modules/config/nix-channel.nix         | 8 ++++++++
 nixos/modules/config/nix-remote-build.nix    | 7 +++++++
 nixos/modules/config/nix.nix                 | 8 +++++++-
 nixos/modules/services/system/nix-daemon.nix | 7 +++++++
 5 files changed, 36 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/config/flakes.nix b/nixos/modules/config/flakes.nix
index d0f5dc6e520a..242d8d3b82b7 100644
--- a/nixos/modules/config/flakes.nix
+++ b/nixos/modules/config/flakes.nix
@@ -1,3 +1,10 @@
+/*
+  Manages the flake registry.
+
+  See also
+   - ./nix.nix
+   - ./nix-channel.nix
+ */
 { config, lib, ... }:
 let
   inherit (lib)
diff --git a/nixos/modules/config/nix-channel.nix b/nixos/modules/config/nix-channel.nix
index c37c3f73c30e..ba8360ffc094 100644
--- a/nixos/modules/config/nix-channel.nix
+++ b/nixos/modules/config/nix-channel.nix
@@ -1,3 +1,11 @@
+/*
+  Manages the things that are needed for a traditional nix-channel based
+  configuration to work.
+
+  See also
+   - ./nix.nix
+   - ./flakes.nix
+ */
 { config, lib, ... }:
 let
   inherit (lib)
diff --git a/nixos/modules/config/nix-remote-build.nix b/nixos/modules/config/nix-remote-build.nix
index c5ffcc8cf0aa..6bc39f3c7527 100644
--- a/nixos/modules/config/nix-remote-build.nix
+++ b/nixos/modules/config/nix-remote-build.nix
@@ -1,3 +1,10 @@
+/*
+  Manages the remote build configuration, /etc/nix/machines
+
+  See also
+   - ./nix.nix
+   - nixos/modules/services/system/nix-daemon.nix
+ */
 { config, lib, ... }:
 
 let
diff --git a/nixos/modules/config/nix.nix b/nixos/modules/config/nix.nix
index 8285db20faa1..aa1a2c3c6a8e 100644
--- a/nixos/modules/config/nix.nix
+++ b/nixos/modules/config/nix.nix
@@ -1,5 +1,11 @@
 /*
-  Manages /etc/nix.conf, build machines and any nix-specific global config files.
+  Manages /etc/nix.conf.
+
+  See also
+   - ./nix-channel.nix
+   - ./flakes.nix
+   - ./nix-remote-build.nix
+   - nixos/modules/services/system/nix-daemon.nix
  */
 { config, lib, pkgs, ... }:
 
diff --git a/nixos/modules/services/system/nix-daemon.nix b/nixos/modules/services/system/nix-daemon.nix
index 72e177dd1775..7e7ebd7adf84 100644
--- a/nixos/modules/services/system/nix-daemon.nix
+++ b/nixos/modules/services/system/nix-daemon.nix
@@ -1,3 +1,10 @@
+/*
+  Declares what makes the nix-daemon work on systemd.
+
+  See also
+   - nixos/modules/config/nix.nix: the nix.conf
+   - nixos/modules/config/nix-remote-build.nix: the nix.conf
+*/
 { config, lib, pkgs, ... }:
 
 with lib;
