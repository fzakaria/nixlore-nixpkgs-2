From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] projecteur: patch udev rule
Date: Wed, 11 Oct 2023 17:52:15 +0000
Message-ID: <260492.patch.e791ced0154a@nixpkgs.nixlore.dev>
In-Reply-To: <260492@nixpkgs.nixlore.dev>
References: <260492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260492/commits/e791ced0154ac8e5caec7b17e75952a0c910ce24
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...-update-udev-rule-add-group-and-mode.patch | 22 +++++++++++++++++++
 pkgs/os-specific/linux/projecteur/default.nix |  6 +++++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/os-specific/linux/projecteur/0001-udev-update-udev-rule-add-group-and-mode.patch

diff --git a/pkgs/os-specific/linux/projecteur/0001-udev-update-udev-rule-add-group-and-mode.patch b/pkgs/os-specific/linux/projecteur/0001-udev-update-udev-rule-add-group-and-mode.patch
new file mode 100644
index 000000000000..b72f150ff622
--- /dev/null
+++ b/pkgs/os-specific/linux/projecteur/0001-udev-update-udev-rule-add-group-and-mode.patch
@@ -0,0 +1,22 @@
+From e1f212477b16c4857b55bf19e9b78382240dffa0 Mon Sep 17 00:00:00 2001
+From: Pol Dellaiera <pol.dellaiera@protonmail.com>
+Date: Wed, 11 Oct 2023 21:52:57 +0200
+Subject: [PATCH] udev: update udev rule, add `group` and `mode`
+
+---
+ 55-projecteur.rules.in | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/55-projecteur.rules.in b/55-projecteur.rules.in
+index aff6749..9b3e5ad 100644
+--- a/55-projecteur.rules.in
++++ b/55-projecteur.rules.in
+@@ -17,4 +17,4 @@ SUBSYSTEMS=="input", ENV{LIBINPUT_DEVICE_GROUP}="5/46d/b503*", ATTRS{name}=="SPO
+ 
+ # Rules for uninput: Essential for creating a virtual input device that 
+ # Projecteur use for forwarding device events to the system after grabbing it
+-KERNEL=="uinput", SUBSYSTEM=="misc", TAG+="uaccess", OPTIONS+="static_node=uinput"
++KERNEL=="uinput", SUBSYSTEM=="misc", TAG+="uaccess", OPTIONS+="static_node=uinput", GROUP="input", MODE="0660"
+-- 
+2.42.0
+
diff --git a/pkgs/os-specific/linux/projecteur/default.nix b/pkgs/os-specific/linux/projecteur/default.nix
index ecb0fe535d35..b81dcee1a5a9 100644
--- a/pkgs/os-specific/linux/projecteur/default.nix
+++ b/pkgs/os-specific/linux/projecteur/default.nix
@@ -13,6 +13,12 @@ mkDerivation rec {
     sha256 = "sha256-kg6oYtJ4H5A6RNATBg+XvMfCb9FlhEBFjfxamGosMQg=";
   };
 
+  patches = [
+    # Add a patch to update the udev rule.
+    # This patch can be removed when this PR land: https://github.com/jahnf/Projecteur/pull/204
+    ./0001-udev-update-udev-rule-add-group-and-mode.patch
+  ];
+
   postPatch = ''
     sed '1i#include <array>' -i src/device.h # gcc12
   '';
