From: "Justin Restivo" <justin@restivo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] noisetorch: remove
Date: Thu, 19 May 2022 03:43:53 +0000
Message-ID: <173571.patch.0998d623eb83@nixpkgs.nixlore.dev>
In-Reply-To: <173571@nixpkgs.nixlore.dev>
References: <173571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173571/commits/0998d623eb833958946a424980d75be4bc018d5e
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |  1 -
 nixos/modules/programs/noisetorch.nix         | 28 -------------
 .../applications/audio/noisetorch/default.nix | 42 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 4 files changed, 73 deletions(-)
 delete mode 100644 nixos/modules/programs/noisetorch.nix
 delete mode 100644 pkgs/applications/audio/noisetorch/default.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 35de34aac10c..e4edb7b3bd49 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -191,7 +191,6 @@
   ./programs/nm-applet.nix
   ./programs/nncp.nix
   ./programs/npm.nix
-  ./programs/noisetorch.nix
   ./programs/oblogout.nix
   ./programs/pantheon-tweaks.nix
   ./programs/partition-manager.nix
diff --git a/nixos/modules/programs/noisetorch.nix b/nixos/modules/programs/noisetorch.nix
deleted file mode 100644
index f76555289f1a..000000000000
--- a/nixos/modules/programs/noisetorch.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-{ config, pkgs, lib, ... }:
-
-with lib;
-
-let cfg = config.programs.noisetorch;
-in {
-  options.programs.noisetorch = {
-    enable = mkEnableOption "noisetorch + setcap wrapper";
-
-    package = mkOption {
-      type = types.package;
-      default = pkgs.noisetorch;
-      defaultText = literalExpression "pkgs.noisetorch";
-      description = ''
-        The noisetorch package to use.
-      '';
-    };
-  };
-
-  config = mkIf cfg.enable {
-    security.wrappers.noisetorch = {
-      owner = "root";
-      group = "root";
-      capabilities = "cap_sys_resource=+ep";
-      source = "${cfg.package}/bin/noisetorch";
-    };
-  };
-}
diff --git a/pkgs/applications/audio/noisetorch/default.nix b/pkgs/applications/audio/noisetorch/default.nix
deleted file mode 100644
index d08991a916bd..000000000000
--- a/pkgs/applications/audio/noisetorch/default.nix
+++ /dev/null
@@ -1,42 +0,0 @@
-{ lib, buildGoModule, fetchFromGitHub, copyDesktopItems }:
-
-buildGoModule rec {
-  pname = "NoiseTorch";
-  version = "0.11.5";
-
-  src = fetchFromGitHub {
-    owner = "lawl";
-    repo = "NoiseTorch";
-    rev = version;
-    sha256 = "sha256-j/6XB3vA5LvTuCxmeB0HONqEDzYg210AWW/h3nCGOD8=";
-  };
-
-  vendorSha256 = null;
-
-  doCheck = false;
-
-  ldflags = [ "-X main.version=${version}"  "-X main.distribution=nix" ];
-
-  subPackages = [ "." ];
-
-  nativeBuildInputs = [ copyDesktopItems ];
-
-  preBuild = ''
-    make -C c/ladspa/
-    go generate
-    rm  ./scripts/*
-  '';
-
-  postInstall = ''
-    install -D ./assets/icon/noisetorch.png $out/share/icons/hicolor/256x256/apps/noisetorch.png
-    copyDesktopItems assets/noisetorch.desktop $out/share/applications/
-  '';
-
-  meta = with lib; {
-    description = "Virtual microphone device with noise supression for PulseAudio";
-    homepage = "https://github.com/lawl/NoiseTorch";
-    license = licenses.gpl3Plus;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ panaeon lom ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7552933a48ef..7057b93e2f57 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8767,8 +8767,6 @@ with pkgs;
 
   noise-repellent = callPackage ../applications/audio/noise-repellent { };
 
-  noisetorch = callPackage ../applications/audio/noisetorch { };
-
   notary = callPackage ../tools/security/notary { };
 
   notify-osd = callPackage ../applications/misc/notify-osd { };
