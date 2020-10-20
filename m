From: "Joseph Long" <me@joseph-long.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] vagrant-virtualbox-image: disable audio, usb, docs build
Date: Tue, 20 Oct 2020 04:33:20 +0000
Message-ID: <101120.patch.d0fd7975ab24@nixpkgs.nixlore.dev>
In-Reply-To: <101120@nixpkgs.nixlore.dev>
References: <101120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101120/commits/d0fd7975ab244e69233bd69c98587205bdd0c3f0
X-GitHub-Login: joseph-long
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/vagrant-virtualbox-image.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/nixos/modules/virtualisation/vagrant-virtualbox-image.nix b/nixos/modules/virtualisation/vagrant-virtualbox-image.nix
index b193b393ccd9..b82f1e28af87 100644
--- a/nixos/modules/virtualisation/vagrant-virtualbox-image.nix
+++ b/nixos/modules/virtualisation/vagrant-virtualbox-image.nix
@@ -8,6 +8,12 @@
     ./virtualbox-image.nix
   ];
 
+  virtualbox.vmHasAudio = false;
+  virtualbox.vmHasUSB = false;
+  sound.enable = false;
+  documentation.man.enable = false;
+  documentation.nixos.enable = false;
+
   users.extraUsers.vagrant.extraGroups = [ "vboxsf" ];
 
   # generate the box v1 format which is much easier to generate
