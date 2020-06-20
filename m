From: "Jacek Generowicz" <jacg@my-post-office.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] WIP: manual: add missing steps to NIXOS_LUSTRATE instructions
Date: Sat, 20 Jun 2020 11:55:51 +0000
Message-ID: <91164.patch.cb4ee4836b9f@nixpkgs.nixlore.dev>
In-Reply-To: <91164@nixpkgs.nixlore.dev>
References: <91164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91164/commits/cb4ee4836b9f14fa5665a2c1bf6d19e7cf8bb640
X-GitHub-Login: jacg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../installation/installing-from-other-distro.xml    | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/nixos/doc/manual/installation/installing-from-other-distro.xml b/nixos/doc/manual/installation/installing-from-other-distro.xml
index 45d68f8787f1..e2b3b3a8ba2f 100644
--- a/nixos/doc/manual/installation/installing-from-other-distro.xml
+++ b/nixos/doc/manual/installation/installing-from-other-distro.xml
@@ -311,10 +311,14 @@ nixpkgs https://nixos.org/channels/nixpkgs-unstable</screen>
      happens.
     </para>
    </warning>
-<screen>
-<prompt>$ </prompt>sudo mv -v /boot /boot.bak &amp;&amp;
-sudo /nix/var/nix/profiles/system/bin/switch-to-configuration boot
-</screen>
+   <screen>
+    <prompt>$ </prompt>sudo mv -v /boot /boot.bak
+    <prompt>$ </prompt>sudo mkdir /boot/
+    <prompt>$ </prompt>sudo umount /boot.bak/efi
+    <prompt>$ </prompt>sudo mount /dev/nvme0n1p1 /boot
+    <prompt>$ </prompt>sudo mv /boot/EFI /boot.bak/efi/
+    <prompt>$ </prompt>sudo NIXOS_INSTALL_BOOTLOADER=1 /nix/var/nix/profiles/system/bin/switch-to-configuration boot
+   </screen>
    <para>
     Cross your fingers, reboot, hopefully you should get a NixOS prompt!
    </para>
