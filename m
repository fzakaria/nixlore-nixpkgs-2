From: "Daniel Barter" <danielbarter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wpa_supplicant: give wheel dbus access
Date: Mon, 16 May 2022 22:24:59 +0000
Message-ID: <173318.patch.081c0a87b55c@nixpkgs.nixlore.dev>
In-Reply-To: <173318@nixpkgs.nixlore.dev>
References: <173318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173318/commits/081c0a87b55cce6765504199598720ed13e5ae2a
X-GitHub-Login: danielbarter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../linux/wpa_supplicant/default.nix          |  4 ++++
 .../wpa_supplicant/wheel_dbus_access.patch    | 22 +++++++++++++++++++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/os-specific/linux/wpa_supplicant/wheel_dbus_access.patch

diff --git a/pkgs/os-specific/linux/wpa_supplicant/default.nix b/pkgs/os-specific/linux/wpa_supplicant/default.nix
index 1d58d47cf663..c6be2fb97ddb 100644
--- a/pkgs/os-specific/linux/wpa_supplicant/default.nix
+++ b/pkgs/os-specific/linux/wpa_supplicant/default.nix
@@ -4,6 +4,7 @@
 , withReadline ? true, readline
 , withPcsclite ? true, pcsclite
 , readOnlyModeSSIDs ? false
+, wheelDbusAccess ? false
 }:
 
 with lib;
@@ -23,6 +24,9 @@ stdenv.mkDerivation rec {
   ] ++ lib.optionals readOnlyModeSSIDs [
     # Allow read-only networks
     ./0001-Implement-read-only-mode-for-ssids.patch
+  ] ++ lib.optionals wheelDbusAccess [
+    # allow wheel to interact with wpa_supplicanat over dbus
+    ./wheel_dbus_access.patch
   ];
 
   # TODO: Patch epoll so that the dbus actually responds
diff --git a/pkgs/os-specific/linux/wpa_supplicant/wheel_dbus_access.patch b/pkgs/os-specific/linux/wpa_supplicant/wheel_dbus_access.patch
new file mode 100644
index 000000000000..d850b7c22956
--- /dev/null
+++ b/pkgs/os-specific/linux/wpa_supplicant/wheel_dbus_access.patch
@@ -0,0 +1,22 @@
+diff --git a/wpa_supplicant/dbus/dbus-wpa_supplicant.conf b/wpa_supplicant/dbus/dbus-wpa_supplicant.conf
+index e81b495f4..d1622c765 100644
+--- a/wpa_supplicant/dbus/dbus-wpa_supplicant.conf
++++ b/wpa_supplicant/dbus/dbus-wpa_supplicant.conf
+@@ -2,16 +2,11 @@
+  "-//freedesktop//DTD D-BUS Bus Configuration 1.0//EN"
+  "http://www.freedesktop.org/standards/dbus/1.0/busconfig.dtd">
+ <busconfig>
+-        <policy user="root">
++        <policy group="wheel">
+                 <allow own="fi.w1.wpa_supplicant1"/>
+ 
+                 <allow send_destination="fi.w1.wpa_supplicant1"/>
+                 <allow send_interface="fi.w1.wpa_supplicant1"/>
+                 <allow receive_sender="fi.w1.wpa_supplicant1" receive_type="signal"/>
+         </policy>
+-        <policy context="default">
+-                <deny own="fi.w1.wpa_supplicant1"/>
+-                <deny send_destination="fi.w1.wpa_supplicant1"/>
+-                <deny receive_sender="fi.w1.wpa_supplicant1" receive_type="signal"/>
+-        </policy>
+ </busconfig>
