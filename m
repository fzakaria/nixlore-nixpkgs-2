From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/18] nixos/tests/installer: add lvmSystemdGenerator test
Date: Fri, 22 May 2020 01:37:10 +0000
Message-ID: <88565.patch.80501a1c4829@nixpkgs.nixlore.dev>
In-Reply-To: <88565@nixpkgs.nixlore.dev>
References: <88565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88565/commits/80501a1c4829bcb6a38ad3f36ee45ad78223dd23
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/installer.nix | 26 ++++++++++++++++++++++++++
 1 file changed, 26 insertions(+)

diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
index 96e03e30ecee..9768c273198b 100644
--- a/nixos/tests/installer.nix
+++ b/nixos/tests/installer.nix
@@ -567,6 +567,32 @@ in {
     '';
   };
 
+  lvmSystemdGenerator = makeInstallerTest "lvmSystemdGenerator" {
+    createPartitions = ''
+      machine.succeed(
+          "flock /dev/vda parted --script /dev/vda -- mklabel msdos"
+          + " mkpart primary 1M 2048M"  # PV1
+          + " set 1 lvm on"
+          + " mkpart primary 2048M -1s"  # PV2
+          + " set 2 lvm on",
+          "udevadm settle",
+          "pvcreate /dev/vda1 /dev/vda2",
+          "vgcreate MyVolGroup /dev/vda1 /dev/vda2",
+          "lvcreate --size 1G --name swap MyVolGroup",
+          "lvcreate --size 2G --name nixos MyVolGroup",
+          "mkswap -f /dev/MyVolGroup/swap -L swap",
+          "swapon -L swap",
+          "mkfs.xfs -L nixos /dev/MyVolGroup/nixos",
+          "mount LABEL=nixos /mnt",
+      )
+    '';
+    postBootCommands = ''
+      machine.succeed("systemctl status lvm2-pvscan@8:1.service")
+      machine.succeed("systemctl status lvm2-monitor.service")
+    '';
+  };
+
+
   # Boot off an encrypted root partition with the default LUKS header format
   luksroot = makeLuksRootTest "luksroot-format1" "";
 
