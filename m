From: "Joseph Long" <me@joseph-long.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] vagrant-virtualbox-image: compute OVF manifest file Format from Open Virtualization Format Specification, sec 5.1: OVF Package Structure
Date: Tue, 20 Oct 2020 04:33:21 +0000
Message-ID: <101120.patch.48ffbbe38e3e@nixpkgs.nixlore.dev>
In-Reply-To: <101120@nixpkgs.nixlore.dev>
References: <101120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101120/commits/48ffbbe38e3e9e766e70b1a9f00c8670221b397a
X-GitHub-Login: joseph-long
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/vagrant-virtualbox-image.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/vagrant-virtualbox-image.nix b/nixos/modules/virtualisation/vagrant-virtualbox-image.nix
index b82f1e28af87..965f1bd8a865 100644
--- a/nixos/modules/virtualisation/vagrant-virtualbox-image.nix
+++ b/nixos/modules/virtualisation/vagrant-virtualbox-image.nix
@@ -41,8 +41,12 @@
       # 4. move the ovf to the fixed location
       mv *.ovf box.ovf
 
-      # TODO: fix the checksum file instead of removing it
       rm *.mf
+      touch box.mf
+      for fname in *; do
+        checksum=$(sha256sum $fname | cut -d' ' -f 1)
+        echo "SHA256($fname)= $checksum" >> box.mf
+      done
 
       # 5. compress everything back together
       tar --owner=0 --group=0 --sort=name --numeric-owner -czf $out .
