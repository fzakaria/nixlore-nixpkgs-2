From: "Eduard Bachmakov" <eduarrrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] initrd: Include hostname in udhcpc DHCP options
Date: Fri, 01 Oct 2021 20:36:13 +0000
Message-ID: <140201.patch.fedc0a6af548@nixpkgs.nixlore.dev>
In-Reply-To: <140201@nixpkgs.nixlore.dev>
References: <140201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140201/commits/fedc0a6af548dc627d8f276c7148af959cf61a14
X-GitHub-Login: eduarrrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use case: host discovery for remote unlock.
---
 .../doc/manual/from_md/release-notes/rl-2111.section.xml  | 8 ++++++++
 nixos/doc/manual/release-notes/rl-2111.section.md         | 2 ++
 nixos/modules/system/boot/initrd-network.nix              | 2 +-
 3 files changed, 11 insertions(+), 1 deletion(-)

diff --git a/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml
index 1e80f635f067..74f873b3e611 100644
--- a/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml
+++ b/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml
@@ -1596,6 +1596,14 @@ Superuser created successfully.
           </listitem>
         </itemizedlist>
       </listitem>
+      <listitem>
+        <para>
+          initrd’s <literal>udhcpc</literal> DHCP client now supplies
+          the
+          <link xlink:href="options.html#networking.hostName">networking.hostName</link>
+          as a DHCP option.
+        </para>
+      </listitem>
     </itemizedlist>
   </section>
 </section>
diff --git a/nixos/doc/manual/release-notes/rl-2111.section.md b/nixos/doc/manual/release-notes/rl-2111.section.md
index a598257f36c0..bf39da9d7f83 100644
--- a/nixos/doc/manual/release-notes/rl-2111.section.md
+++ b/nixos/doc/manual/release-notes/rl-2111.section.md
@@ -457,3 +457,5 @@ In addition to numerous new and upgraded packages, this release has the followin
     - `virtualisation.libvirtd.qemu*` options (e.g.: `virtualisation.libvirtd.qemuRunAsRoot`) were moved to [`virtualisation.libvirtd.qemu`](options.html#opt-virtualisation.libvirtd.qemu) submodule,
     - software TPM1/TPM2 support (e.g.: Windows 11 guests) ([`virtualisation.libvirtd.qemu.swtpm`](options.html#opt-virtualisation.libvirtd.qemu.swtpm)),
     - custom OVMF package (e.g.: `pkgs.OVMFFull` with HTTP, CSM and Secure Boot support) ([`virtualisation.libvirtd.qemu.ovmf.package`](options.html#opt-virtualisation.libvirtd.qemu.ovmf.package)).
+
+- initrd's `udhcpc` DHCP client now supplies the [networking.hostName](options.html#networking.hostName) as a DHCP option.
diff --git a/nixos/modules/system/boot/initrd-network.nix b/nixos/modules/system/boot/initrd-network.nix
index 2a7417ed3715..4a8550f08f9f 100644
--- a/nixos/modules/system/boot/initrd-network.nix
+++ b/nixos/modules/system/boot/initrd-network.nix
@@ -39,7 +39,7 @@ let
       fi
     '';
 
-  udhcpcArgs = toString cfg.udhcpc.extraArgs;
+  udhcpcArgs = "-x hostname:${config.networking.hostName} " + toString cfg.udhcpc.extraArgs;
 
 in
 
