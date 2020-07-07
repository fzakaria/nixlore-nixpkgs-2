From: "Tethys Svensson" <freaken@freaken.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] busybox: Add a default udhcpc dispatcher script
Date: Tue, 07 Jul 2020 14:09:31 +0000
Message-ID: <92581.patch.b98ad8de37f5@nixpkgs.nixlore.dev>
In-Reply-To: <92581@nixpkgs.nixlore.dev>
References: <92581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92581/commits/b98ad8de37f5c0d5438afd4f894ebf6d1df625ab
X-GitHub-Login: TethysSvensson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The udhcpc binary which currently ships as part of the busybox
derivation will by default search for a dispatcher script at the
location /usr/share/udhcpc/default.script.

This commit includes a working default script with udhcpc and updates
the location where udhcpc searches for this script.

The script was taken the script from the udhcpc package in debian
buster. The only changes from that script is to make it use paths from
the nix store and remove the run-time check for /sbin/resolvconf.
---
 pkgs/os-specific/linux/busybox/default.nix    |  9 +++
 pkgs/os-specific/linux/busybox/default.script | 66 +++++++++++++++++++
 2 files changed, 75 insertions(+)
 create mode 100755 pkgs/os-specific/linux/busybox/default.script

diff --git a/pkgs/os-specific/linux/busybox/default.nix b/pkgs/os-specific/linux/busybox/default.nix
index 430066831b87..a63ea958b615 100644
--- a/pkgs/os-specific/linux/busybox/default.nix
+++ b/pkgs/os-specific/linux/busybox/default.nix
@@ -80,6 +80,9 @@ stdenv.mkDerivation rec {
     # Bump from 4KB, much faster I/O
     CONFIG_FEATURE_COPYBUF_KB 64
 
+    # Set the path for the udhcpc script
+    CONFIG_UDHCPC_DEFAULT_SCRIPT "$out/share/default.script"
+
     ${extraConfig}
     CONFIG_CROSS_COMPILER_PREFIX "${stdenv.cc.targetPrefix}"
     ${libcConfig}
@@ -94,6 +97,12 @@ stdenv.mkDerivation rec {
     makeFlagsArray+=("CC=${stdenv.cc.targetPrefix}cc -isystem ${musl.dev}/include -B${musl}/lib -L${musl}/lib")
   '';
 
+  postInstall = ''
+    mkdir $out/share
+    substituteAll ${./default.script} $out/share/default.script
+    chmod +x $out/share/default.script
+  '';
+
   depsBuildBuild = [ buildPackages.stdenv.cc ];
 
   buildInputs = lib.optionals (enableStatic && !useMusl && stdenv.cc.libc ? static) [ stdenv.cc.libc stdenv.cc.libc.static ];
diff --git a/pkgs/os-specific/linux/busybox/default.script b/pkgs/os-specific/linux/busybox/default.script
new file mode 100755
index 000000000000..298616e6527c
--- /dev/null
+++ b/pkgs/os-specific/linux/busybox/default.script
@@ -0,0 +1,66 @@
+#!@bash@/bin/sh
+# Busybox udhcpc dispatcher script.
+# Copyright (C) 2009 by Axel Beckert.
+# Copyright (C) 2014 by Michael Tokarev.
+#
+# Based on the busybox example scripts and the old udhcp source
+# package default.* scripts.
+
+RESOLV_CONF="/etc/resolv.conf"
+
+log() {
+    @out@/bin/logger -t "udhcpc[$PPID]" -p daemon.$1 "$interface: $2"
+}
+
+case $1 in
+    bound|renew)
+
+	# Configure new IP address.
+	# Do it unconditionally even if the address hasn't changed,
+	# to also set subnet, broadcast, mtu, ...
+	@out@/bin/ifconfig $interface ${mtu:+mtu $mtu} \
+	    $ip netmask $subnet ${broadcast:+broadcast $broadcast}
+
+	# get current ("old") routes (after setting new IP)
+	crouter=$(@out@/bin/ip -4 route show dev $interface |
+	          @out@/bin/awk '$1 == "default" { print $3; }')
+	router="${router%% *}" # linux kernel supports only one (default) route
+	if [ ".$router" != ".$crouter" ]; then
+	    # reset just default routes
+	    @out@/bin/ip -4 route flush exact 0.0.0.0/0 dev $interface
+	fi
+	if [ -n "$router" ]; then
+	    # special case for /32 subnets: use onlink keyword
+	    [ ".$subnet" = .255.255.255.255 ] \
+		    && onlink=onlink || onlink=
+	    @out@/bin/ip -4 route add default via $router dev $interface $onlink
+	fi
+
+	# Update resolver configuration file
+	[ -n "$domain" ] && R="domain $domain" || R=""
+	for i in $dns; do
+	    R="$R
+nameserver $i"
+	done
+
+        echo "$R" > "$RESOLV_CONF"
+
+	log info "$1: IP=$ip/$subnet router=$router domain=\"$domain\" dns=\"$dns\" lease=$lease"
+	;;
+
+    deconfig)
+	@out@/bin/ip link set $interface up
+	@out@/bin/ip -4 addr flush dev $interface
+	@out@/bin/ip -4 route flush dev $interface
+	log notice "deconfigured"
+	;;
+
+    leasefail | nak)
+	log err "configuration failed: $1: $message"
+	;;
+
+    *)
+	echo "$0: Unknown udhcpc command: $1" >&2
+	exit 1
+	;;
+esac
