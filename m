From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/18] systemd_with_lvm2: remove
Date: Fri, 22 May 2020 01:36:59 +0000
Message-ID: <88565.patch.b322f24c30b1@nixpkgs.nixlore.dev>
In-Reply-To: <88565@nixpkgs.nixlore.dev>
References: <88565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88565/commits/b322f24c30b12a4fa171e9b3c269e472ab449b5b
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instead, prompt user to add lvm to systemd.packages, which is a
cleaner way, and we don't need to rebuild the world by changing systemd
globally.

Initially introduced in c0fd88748a66c9ca38092fdbf7e97f765c8e411d.
---
 pkgs/top-level/aliases.nix      | 2 +-
 pkgs/top-level/all-packages.nix | 8 --------
 2 files changed, 1 insertion(+), 9 deletions(-)

diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 3b4019fde139..49afad9b2f0e 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -541,7 +541,7 @@ mapAliases ({
   sup = throw "deprecated in 2019-09-10: abandoned by upstream";
   system_config_printer = system-config-printer;  # added 2016-01-03
   systemd-cryptsetup-generator = throw "systemd-cryptsetup-generator is now included in the systemd package"; # added 2020-05-05
-  systemd_with_lvm2 = throw "please add lvm2 system generators by setting systemd.packages = [ pkgs.lvm2 ];"; # added 2019-04-30
+  systemd_with_lvm2 = throw "please set systemd.packages = [ pkgs.lvm2 ]; instead of using systemd_with_lvm2"; # added 2019-05-05
   systool = sysfsutils; # added 2018-04-25
   tahoelafs = tahoe-lafs; # added 2018-03-26
   tangogps = foxtrotgps; # added 2020-01-26
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4aa3d61b5278..e232e3ec836f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17400,14 +17400,6 @@ in
   };
   udev = systemd; # TODO: move to aliases.nix
 
-  # In nixos, you can set systemd.package = pkgs.systemd_with_lvm2 to get
-  # LVM2 working in systemd.
-  systemd_with_lvm2 = pkgs.appendToName "with-lvm2" (pkgs.lib.overrideDerivation pkgs.systemd (p: {
-      postInstall = p.postInstall + ''
-        cp "${pkgs.lvm2}/lib/systemd/system-generators/"* $out/lib/systemd/system-generators
-      '';
-  }));
-
   systemd-wait = callPackage ../os-specific/linux/systemd-wait { };
 
   sysvinit = callPackage ../os-specific/linux/sysvinit { };
