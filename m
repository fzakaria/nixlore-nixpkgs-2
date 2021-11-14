From: "Pasquale" <p3dimaria@hotmail.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tuned:init
Date: Sun, 14 Nov 2021 16:06:24 +0000
Message-ID: <145949.patch.8b6253aa19af@nixpkgs.nixlore.dev>
In-Reply-To: <145949@nixpkgs.nixlore.dev>
References: <145949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145949/commits/8b6253aa19afb0d234ad006cdd890aec7fa212a1
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/hardware/tuned.nix | 22 ++++++++++++++++++++++
 pkgs/tools/misc/tuned/default.nix         |  6 +++++-
 2 files changed, 27 insertions(+), 1 deletion(-)
 create mode 100644 nixos/modules/services/hardware/tuned.nix

diff --git a/nixos/modules/services/hardware/tuned.nix b/nixos/modules/services/hardware/tuned.nix
new file mode 100644
index 000000000000..71b0c9d7994f
--- /dev/null
+++ b/nixos/modules/services/hardware/tuned.nix
@@ -0,0 +1,22 @@
+{ config, pkgs, lib, ... }:
+let
+  cfg = config.services.tuned;
+  p = pkgs.python39Packages.tuned;
+in
+{
+  options.services.tuned = {
+    enable = lib.mkEnableOption "tuned, a performance tuning daemon";
+  };
+
+  config = lib.mkIf cfg.enable {
+    environment.systemPackages = [ p ];
+    environment.etc.tuned = {
+      source = "${p}/etc/tuned";
+      mode = "0600";
+    };
+    systemd.packages = [ p ];
+    systemd.tmpfiles.packages = [ p ];
+    services.dbus.packages = [ p ];
+
+  };
+}
diff --git a/pkgs/tools/misc/tuned/default.nix b/pkgs/tools/misc/tuned/default.nix
index 0b6d977eb073..325c95aed47f 100644
--- a/pkgs/tools/misc/tuned/default.nix
+++ b/pkgs/tools/misc/tuned/default.nix
@@ -56,6 +56,10 @@ python.pkgs.buildPythonApplication rec{
       install -D $i.py bin/$i
       chmod a+x bin/$i
     done
+    for f in tuned/consts.py tuned-adm.bash man/* profiles/*/*
+    do
+      substituteInPlace $f --replace /usr/lib $out/lib
+    done
   '';
 
   postInstall = ''
@@ -68,7 +72,6 @@ python.pkgs.buildPythonApplication rec{
     install -Dt $out/share/polkit-1/actions com.redhat.tuned.policy
     install -Dt $out/share/icons/hicolor/scalable/apps icons/tuned.svg
     install -D dbus.conf $out/share/dbus-1/system.d/tuned.conf
-    install -D modules.conf $out/etc/modprobe.d/tuned.conf
 
     mkdir -p $out/libexec/tuned
     for i in $libexecNames
@@ -82,6 +85,7 @@ python.pkgs.buildPythonApplication rec{
     libTuned=$out/lib/tuned
     mv profiles $libTuned
     mv $libTuned/{realtime/realtime,realtime-virtual-guest/realtime-virtual-guest,realtime-virtual-host/realtime-virtual-host,cpu-partitioning/cpu-partitioning}-variables.conf $etcTuned
+    touch $etcTuned/tuned-main.conf
     install -D recommend.conf $libTuned/recommend.d/50-tuned.conf
 
     #RHEL renamed pyperf to python-perf
