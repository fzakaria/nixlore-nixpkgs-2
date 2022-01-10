From: "Nick Janus" <nick@nondesignated.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] minigalaxy: adds program module with support for wine
Date: Mon, 10 Jan 2022 04:27:09 +0000
Message-ID: <154238.patch.1e53964de3f7@nixpkgs.nixlore.dev>
In-Reply-To: <154238@nixpkgs.nixlore.dev>
References: <154238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154238/commits/1e53964de3f7ddd1f9c20bf2c940127c0f24abb1
X-GitHub-Login: nickjanus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Minigalaxy checks for wine in its path when a user enables windows games
support. If found, Minigalaxy will use that wine install for
launching/installing games.
---
 maintainers/maintainer-list.nix               |  6 ++++
 nixos/modules/module-list.nix                 |  1 +
 nixos/modules/programs/minigalaxy.nix         | 29 +++++++++++++++++++
 pkgs/applications/misc/minigalaxy/wrapper.nix | 19 ++++++++++++
 pkgs/top-level/all-packages.nix               |  3 +-
 5 files changed, 57 insertions(+), 1 deletion(-)
 create mode 100644 nixos/modules/programs/minigalaxy.nix
 create mode 100644 pkgs/applications/misc/minigalaxy/wrapper.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index ea7ec01cb75a..bd3665589a67 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -8536,6 +8536,12 @@
     githubId = 450276;
     name = "Nick Hu";
   };
+  nickjanus = {
+    email = "nixpkgs@nondesignated.com";
+    github = "nickjanus";
+    githubId = 4349104;
+    name = "Nick Janus";
+  };
   nicknovitski = {
     email = "nixpkgs@nicknovitski.com";
     github = "nicknovitski";
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 12def3d0da87..aaf2f017f322 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -171,6 +171,7 @@
   ./programs/liboping.nix
   ./programs/light.nix
   ./programs/mosh.nix
+  ./programs/minigalaxy.nix
   ./programs/mininet.nix
   ./programs/msmtp.nix
   ./programs/mtr.nix
diff --git a/nixos/modules/programs/minigalaxy.nix b/nixos/modules/programs/minigalaxy.nix
new file mode 100644
index 000000000000..d351da258c5d
--- /dev/null
+++ b/nixos/modules/programs/minigalaxy.nix
@@ -0,0 +1,29 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  cfg = config.programs.minigalaxy;
+
+  minigalaxy = pkgs.minigalaxy.override {
+    withWine = cfg.withWine;
+  };
+in {
+  options.programs.minigalaxy = {
+    enable = mkEnableOption "minigalaxy";
+
+    withWine = mkOption {
+      type = types.bool;
+      default = true;
+      description = ''
+        Include wine in minigalaxy's PATH
+      '';
+    };
+  };
+
+  config = mkIf cfg.enable {
+    environment.systemPackages = [ minigalaxy ];
+  };
+
+  meta.maintainers = with maintainers; [ nickjanus ];
+}
diff --git a/pkgs/applications/misc/minigalaxy/wrapper.nix b/pkgs/applications/misc/minigalaxy/wrapper.nix
new file mode 100644
index 000000000000..0da7b9034cfa
--- /dev/null
+++ b/pkgs/applications/misc/minigalaxy/wrapper.nix
@@ -0,0 +1,19 @@
+{ lib
+, pkgs
+, minigalaxy-unwrapped
+, wine
+, withWine ? true
+}:
+
+pkgs.symlinkJoin {
+  name = "minigalaxy wrapper";
+  paths = [
+    minigalaxy-unwrapped
+  ];
+  buildInputs = [
+    pkgs.makeWrapper
+  ];
+  postBuild = lib.optionalString withWine ''
+    wrapProgram $out/bin/minigalaxy --prefix PATH : ${lib.makeBinPath [ wine ]}
+  '';
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index df79ce845481..40a68ba8a34e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -27051,7 +27051,8 @@ with pkgs;
 
   minicom = callPackage ../tools/misc/minicom { };
 
-  minigalaxy = callPackage ../applications/misc/minigalaxy { };
+  minigalaxy-unwrapped = callPackage ../applications/misc/minigalaxy { };
+  minigalaxy = callPackage ../applications/misc/minigalaxy/wrapper.nix { };
 
   minimodem = callPackage ../applications/radio/minimodem { };
 
