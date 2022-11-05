From: "David Arnold" <david.arnold@iohk.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos,doc: use networkmanager and nmtui to improve installation device UX
Date: Sat, 05 Nov 2022 22:59:48 +0000
Message-ID: <199777.patch.379fb7b346b2@nixpkgs.nixlore.dev>
In-Reply-To: <199777@nixpkgs.nixlore.dev>
References: <199777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199777/commits/379fb7b346b2113d1efdcf6fe3e68d4ab34a704b
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../profiles/installation-device.section.md   |  2 +-
 .../profiles/installation-device.section.xml  |  2 +-
 .../installation/installing.chapter.xml       | 60 ++++---------------
 .../from_md/release-notes/rl-2211.section.xml |  9 +++
 .../manual/installation/installing.chapter.md | 52 +++-------------
 .../manual/release-notes/rl-2211.section.md   |  2 +
 .../modules/profiles/installation-device.nix  | 21 ++++---
 7 files changed, 47 insertions(+), 101 deletions(-)

diff --git a/nixos/doc/manual/configuration/profiles/installation-device.section.md b/nixos/doc/manual/configuration/profiles/installation-device.section.md
index ae9f8fa7757f..4af59af74007 100644
--- a/nixos/doc/manual/configuration/profiles/installation-device.section.md
+++ b/nixos/doc/manual/configuration/profiles/installation-device.section.md
@@ -14,7 +14,7 @@ NixOS manual is shown automatically on TTY 8, udisks is disabled.
 Autologin is enabled as `nixos` user, while passwordless
 login as both `root` and `nixos` is possible.
 Passwordless `sudo` is enabled too.
-[wpa_supplicant](#opt-networking.wireless.enable) is
+[NetworkManager](#opt-networking.networkmanager.enable) is
 enabled, but configured to not autostart.
 
 It is explained how to login, start the ssh server, and if available,
diff --git a/nixos/doc/manual/from_md/configuration/profiles/installation-device.section.xml b/nixos/doc/manual/from_md/configuration/profiles/installation-device.section.xml
index 837e69df06e1..b88b8392001d 100644
--- a/nixos/doc/manual/from_md/configuration/profiles/installation-device.section.xml
+++ b/nixos/doc/manual/from_md/configuration/profiles/installation-device.section.xml
@@ -18,7 +18,7 @@
     user, while passwordless login as both <literal>root</literal> and
     <literal>nixos</literal> is possible. Passwordless
     <literal>sudo</literal> is enabled too.
-    <link linkend="opt-networking.wireless.enable">wpa_supplicant</link>
+    <link linkend="opt-networking.networkmanager.enable">NetworkManager</link>
     is enabled, but configured to not autostart.
   </para>
   <para>
diff --git a/nixos/doc/manual/from_md/installation/installing.chapter.xml b/nixos/doc/manual/from_md/installation/installing.chapter.xml
index 02a0f14b984a..3f4dedbf5be5 100644
--- a/nixos/doc/manual/from_md/installation/installing.chapter.xml
+++ b/nixos/doc/manual/from_md/installation/installing.chapter.xml
@@ -247,7 +247,7 @@ $ sudo -i
         manually using <literal>ifconfig</literal>.
       </para>
       <para>
-        On the graphical installer, you can configure the network, wifi
+        On the graphical installer, you can configure the network, Wi-Fi
         included, through NetworkManager. Using the
         <literal>nmtui</literal> program, you can do so even in a
         non-graphical session. If you prefer to configure the network
@@ -255,53 +255,17 @@ $ sudo -i
         <literal>systemctl stop NetworkManager</literal>.
       </para>
       <para>
-        On the minimal installer, NetworkManager is not available, so
-        configuration must be perfomed manually. To configure the wifi,
-        first start wpa_supplicant with
-        <literal>sudo systemctl start wpa_supplicant</literal>, then run
-        <literal>wpa_cli</literal>. For most home networks, you need to
-        type in the following commands:
+        On the minimal installer, the configuration must be perfomed on
+        the command line. To configure the Wi-Fi, first start the
+        NetworkManager with
+        <literal>sudo systemctl start NetworkManager</literal>, then run
+        <literal>sudo nmtui connect</literal> to guide you through the
+        process.
       </para>
-      <programlisting>
-&gt; add_network
-0
-&gt; set_network 0 ssid &quot;myhomenetwork&quot;
-OK
-&gt; set_network 0 psk &quot;mypassword&quot;
-OK
-&gt; set_network 0 key_mgmt WPA-PSK
-OK
-&gt; enable_network 0
-OK
-</programlisting>
       <para>
         For enterprise networks, for example
-        <emphasis>eduroam</emphasis>, instead do:
-      </para>
-      <programlisting>
-&gt; add_network
-0
-&gt; set_network 0 ssid &quot;eduroam&quot;
-OK
-&gt; set_network 0 identity &quot;myname@example.com&quot;
-OK
-&gt; set_network 0 password &quot;mypassword&quot;
-OK
-&gt; set_network 0 key_mgmt WPA-EAP
-OK
-&gt; enable_network 0
-OK
-</programlisting>
-      <para>
-        When successfully connected, you should see a line such as this
-        one
-      </para>
-      <programlisting>
-&lt;3&gt;CTRL-EVENT-CONNECTED - Connection to 32:85:ab:ef:24:5c completed [id=0 id_str=]
-</programlisting>
-      <para>
-        you can now leave <literal>wpa_cli</literal> by typing
-        <literal>quit</literal>.
+        <emphasis>eduroam</emphasis>, instead use the more complete
+        <literal>sudo nmtui</literal> interface to configure the Wi-Fi.
       </para>
       <para>
         If you would like to continue the installation from a different
@@ -681,9 +645,9 @@ OK
           <para>
             If you need to configure networking for your machine the
             configuration options are described in
-            <xref linkend="sec-networking" />. In particular, while wifi
-            is supported on the installation image, it is not enabled by
-            default in the configuration generated by
+            <xref linkend="sec-networking" />. In particular, while
+            Wi-Fi is supported on the installation image, it is not
+            enabled by default in the configuration generated by
             <literal>nixos-generate-config</literal>.
           </para>
           <para>
diff --git a/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml
index 02cb2dd9ccd1..88cc9b529f35 100644
--- a/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml
+++ b/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml
@@ -177,6 +177,15 @@
           official announcement.
         </para>
       </listitem>
+      <listitem>
+        <para>
+          The installation device profile (e.g. used for the ISO
+          installer) has now a friendlier way to discover and connect to
+          wifi networks from the command line via
+          <literal>nmtui connect</literal> &amp;
+          <literal>nmtui</literal>
+        </para>
+      </listitem>
     </itemizedlist>
   </section>
   <section xml:id="sec-release-22.11-new-services">
diff --git a/nixos/doc/manual/installation/installing.chapter.md b/nixos/doc/manual/installation/installing.chapter.md
index 44e7e29421d6..c934783f7c24 100644
--- a/nixos/doc/manual/installation/installing.chapter.md
+++ b/nixos/doc/manual/installation/installing.chapter.md
@@ -155,55 +155,19 @@ download lots of stuff (such as source tarballs or Nixpkgs channel
 binaries). It's best if you have a DHCP server on your network.
 Otherwise configure networking manually using `ifconfig`.
 
-On the graphical installer, you can configure the network, wifi
+On the graphical installer, you can configure the network, Wi-Fi
 included, through NetworkManager. Using the `nmtui` program, you can do
 so even in a non-graphical session. If you prefer to configure the
 network manually, disable NetworkManager with
 `systemctl stop NetworkManager`.
 
-On the minimal installer, NetworkManager is not available, so
-configuration must be perfomed manually. To configure the wifi, first
-start wpa_supplicant with `sudo systemctl start wpa_supplicant`, then
-run `wpa_cli`. For most home networks, you need to type in the following
-commands:
-
-```plain
-> add_network
-0
-> set_network 0 ssid "myhomenetwork"
-OK
-> set_network 0 psk "mypassword"
-OK
-> set_network 0 key_mgmt WPA-PSK
-OK
-> enable_network 0
-OK
-```
-
-For enterprise networks, for example *eduroam*, instead do:
-
-```plain
-> add_network
-0
-> set_network 0 ssid "eduroam"
-OK
-> set_network 0 identity "myname@example.com"
-OK
-> set_network 0 password "mypassword"
-OK
-> set_network 0 key_mgmt WPA-EAP
-OK
-> enable_network 0
-OK
-```
-
-When successfully connected, you should see a line such as this one
-
-```plain
-<3>CTRL-EVENT-CONNECTED - Connection to 32:85:ab:ef:24:5c completed [id=0 id_str=]
-```
+On the minimal installer, the configuration must be perfomed on the
+command line. To configure the Wi-Fi, first start the NetworkManager
+with `sudo systemctl start NetworkManager`, then run
+`sudo nmtui connect` to guide you through the process.
 
-you can now leave `wpa_cli` by typing `quit`.
+For enterprise networks, for example *eduroam*, instead use the more
+complete `sudo nmtui` interface to configure the Wi-Fi.
 
 If you would like to continue the installation from a different machine
 you can use activated SSH daemon. You need to copy your ssh key to
@@ -449,7 +413,7 @@ Use the following commands:
 
     If you need to configure networking for your machine the
     configuration options are described in [](#sec-networking). In
-    particular, while wifi is supported on the installation image, it is
+    particular, while Wi-Fi is supported on the installation image, it is
     not enabled by default in the configuration generated by
     `nixos-generate-config`.
 
diff --git a/nixos/doc/manual/release-notes/rl-2211.section.md b/nixos/doc/manual/release-notes/rl-2211.section.md
index 43abb40b8a04..c227082ea1a6 100644
--- a/nixos/doc/manual/release-notes/rl-2211.section.md
+++ b/nixos/doc/manual/release-notes/rl-2211.section.md
@@ -66,6 +66,8 @@ In addition to numerous new and upgraded packages, this release has the followin
 
 - `hardware.nvidia` has a new option `open` that can be used to opt in the opensource version of NVIDIA kernel driver. Note that the driver's support for GeForce and Workstation GPUs is still alpha quality, see [NVIDIA Releases Open-Source GPU Kernel Modules](https://developer.nvidia.com/blog/nvidia-releases-open-source-gpu-kernel-modules/) for the official announcement.
 
+- The installation device profile (e.g. used for the ISO installer) has now a friendlier way to discover and connect to wifi networks from the command line via `nmtui connect` & `nmtui`
+
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
 ## New Services {#sec-release-22.11-new-services}
diff --git a/nixos/modules/profiles/installation-device.nix b/nixos/modules/profiles/installation-device.nix
index ae9be08c8d85..6a3d7580db4a 100644
--- a/nixos/modules/profiles/installation-device.nix
+++ b/nixos/modules/profiles/installation-device.nix
@@ -55,9 +55,11 @@ with lib;
       for either "root" or "nixos" with `passwd` or add an ssh key
       to /home/nixos/.ssh/authorized_keys be able to login.
 
-      If you need a wireless connection, type
-      `sudo systemctl start wpa_supplicant` and configure a
-      network using `wpa_cli`. See the NixOS manual for details.
+      **Enable WiFi**
+
+       - `sudo nmtui connect`
+
+      See the NixOS manual for details.
     '' + optionalString config.services.xserver.enable ''
 
       Type `sudo systemctl start display-manager' to
@@ -74,16 +76,21 @@ with lib;
       permitRootLogin = "yes";
     };
 
-    # Enable wpa_supplicant, but don't start it by default.
-    networking.wireless.enable = mkDefault true;
-    networking.wireless.userControlled.enable = true;
-    systemd.services.wpa_supplicant.wantedBy = mkOverride 50 [];
+    # Enable networkmanager, but don't start it by default.
+    networking.wireless.enable = mkDefault false;
+    networking.networkmanager.enable = mkDefault true;
+    systemd.services.NetworkManager.wantedBy = mkOverride 50 [];
 
     # Tell the Nix evaluator to garbage collect more aggressively.
     # This is desirable in memory-constrained environments that don't
     # (yet) have swap set up.
     environment.variables.GC_INITIAL_HEAP_SIZE = "1M";
 
+    # Ship the networkmanager package for an improved wifi user experience
+    # when configuring wifi on the command line via:
+    # - `sudo nmtui connect`
+    environment.systemPackages = [pkgs.networkmanager];
+
     # Make the installer more likely to succeed in low memory
     # environments.  The kernel's overcommit heustistics bite us
     # fairly often, preventing processes such as nix-worker or
