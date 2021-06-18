From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/libvirtd: rename libvirtd group to libvirt
Date: Fri, 18 Jun 2021 15:02:15 +0000
Message-ID: <127364.patch.2fd56d434ae3@nixpkgs.nixlore.dev>
In-Reply-To: <127364@nixpkgs.nixlore.dev>
References: <127364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127364/commits/2fd56d434ae3414828aa7ec79350ea4c1cb954ef
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change is in order to be consistent with the majority of other
distros
---
 nixos/modules/misc/ids.nix                | 4 ++--
 nixos/modules/virtualisation/libvirtd.nix | 6 +++---
 2 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
index 05cc5002aaf6..25745a705973 100644
--- a/nixos/modules/misc/ids.nix
+++ b/nixos/modules/misc/ids.nix
@@ -104,7 +104,7 @@ in
       smtpq = 64;
       supybot = 65;
       iodined = 66;
-      #libvirtd = 67; # unused
+      #libvirt = 67; # unused
       graphite = 68;
       #statsd = 69; # removed 2018-11-14
       transmission = 70;
@@ -420,7 +420,7 @@ in
       smtpq = 64;
       supybot = 65;
       iodined = 66;
-      libvirtd = 67;
+      libvirt = 67;
       graphite = 68;
       #statsd = 69; # removed 2018-11-14
       transmission = 70;
diff --git a/nixos/modules/virtualisation/libvirtd.nix b/nixos/modules/virtualisation/libvirtd.nix
index f43c44f5dcab..ccdad1b1131f 100644
--- a/nixos/modules/virtualisation/libvirtd.nix
+++ b/nixos/modules/virtualisation/libvirtd.nix
@@ -40,7 +40,7 @@ in {
       default = false;
       description = ''
         This option enables libvirtd, a daemon that manages
-        virtual machines. Users in the "libvirtd" group can interact with
+        virtual machines. Users in the "libvirt" group can interact with
         the daemon (e.g. to start or stop VMs) using the
         <command>virsh</command> command line tool, among others.
       '';
@@ -164,7 +164,7 @@ in {
 
     boot.kernelModules = [ "tun" ];
 
-    users.groups.libvirtd.gid = config.ids.gids.libvirtd;
+    users.groups.libvirt.gid = config.ids.gids.libvirt;
 
     # libvirtd runs qemu as this user and group by default
     users.extraGroups.qemu-libvirtd.gid = config.ids.gids.qemu-libvirtd;
@@ -280,7 +280,7 @@ in {
     security.polkit.extraConfig = ''
       polkit.addRule(function(action, subject) {
         if (action.id == "org.libvirt.unix.manage" &&
-          subject.isInGroup("libvirtd")) {
+          subject.isInGroup("libvirt")) {
           return polkit.Result.YES;
         }
       });
