From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unixtools: align attribute name with filename
Date: Thu, 14 Jan 2021 08:00:45 +0000
Message-ID: <109344.patch.124655ed49f8@nixpkgs.nixlore.dev>
In-Reply-To: <109344@nixpkgs.nixlore.dev>
References: <109344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109344/commits/124655ed49f8c44b0004d6098c2f1134b3404c10
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(so they can be easier matched)
---
 pkgs/top-level/all-packages.nix |   2 +-
 pkgs/top-level/unix-tools.nix   | 195 --------------------------------
 pkgs/top-level/unixtools.nix    | 195 ++++++++++++++++++++++++++++++++
 3 files changed, 196 insertions(+), 196 deletions(-)
 delete mode 100644 pkgs/top-level/unix-tools.nix
 create mode 100644 pkgs/top-level/unixtools.nix

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c565f77f3dde..0d19db7332c4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -29401,7 +29401,7 @@ in
   apeClex = callPackage ../applications/misc/ape/apeclex.nix { };
 
   # Unix tools
-  unixtools = recurseIntoAttrs (callPackages ./unix-tools.nix { });
+  unixtools = recurseIntoAttrs (callPackages ./unixtools.nix { });
   inherit (unixtools) hexdump ps logger eject umount
                       mount wall hostname more sysctl getconf
                       getent locale killall xxd watch;
diff --git a/pkgs/top-level/unix-tools.nix b/pkgs/top-level/unix-tools.nix
deleted file mode 100644
index b4f708ad5651..000000000000
--- a/pkgs/top-level/unix-tools.nix
+++ /dev/null
@@ -1,195 +0,0 @@
-{ pkgs, buildEnv, runCommand, lib, stdenv }:
-
-# These are some unix tools that are commonly included in the /usr/bin
-# and /usr/sbin directory under more normal distributions. Along with
-# coreutils, these are commonly assumed to be available by build
-# systems, but we can't assume they are available. In Nix, we list
-# each program by name directly through this unixtools attribute.
-
-# You should always try to use single binaries when available. For
-# instance, if your program needs to use "ps", just list it as a build
-# input, not "procps" which requires Linux.
-
-with lib;
-
-let
-  version = "1003.1-2008";
-
-  singleBinary = cmd: providers: let
-      provider = providers.${stdenv.hostPlatform.parsed.kernel.name} or providers.linux;
-      bin = "${getBin provider}/bin/${cmd}";
-      manpage = "${getOutput "man" provider}/share/man/man1/${cmd}.1.gz";
-    in runCommand "${cmd}-${version}" {
-      meta = {
-        priority = 10;
-        platforms = lib.platforms.${stdenv.hostPlatform.parsed.kernel.name} or lib.platforms.all;
-      };
-      passthru = { inherit provider; };
-      preferLocalBuild = true;
-    } ''
-      if ! [ -x ${bin} ]; then
-        echo Cannot find command ${cmd}
-        exit 1
-      fi
-
-      mkdir -p $out/bin
-      ln -s ${bin} $out/bin/${cmd}
-
-      if [ -f ${manpage} ]; then
-        mkdir -p $out/share/man/man1
-        ln -s ${manpage} $out/share/man/man1/${cmd}.1.gz
-      fi
-    '';
-
-  # more is unavailable in darwin
-  # so we just use less
-  more_compat = runCommand "more-${version}" {} ''
-    mkdir -p $out/bin
-    ln -s ${pkgs.less}/bin/less $out/bin/more
-  '';
-
-  bins = mapAttrs singleBinary {
-    # singular binaries
-    arp = {
-      linux = pkgs.nettools;
-      darwin = pkgs.darwin.network_cmds;
-    };
-    col = {
-      linux = pkgs.util-linux;
-      darwin = pkgs.darwin.text_cmds;
-    };
-    column = {
-      linux = pkgs.util-linux;
-      darwin = pkgs.netbsd.column;
-    };
-    eject = {
-      linux = pkgs.util-linux;
-    };
-    getconf = {
-      linux = if stdenv.hostPlatform.libc == "glibc" then pkgs.stdenv.cc.libc
-              else pkgs.netbsd.getconf;
-      darwin = pkgs.darwin.system_cmds;
-    };
-    getent = {
-      linux = if stdenv.hostPlatform.libc == "glibc" then pkgs.stdenv.cc.libc
-              else pkgs.netbsd.getent;
-      darwin = pkgs.netbsd.getent;
-    };
-    getopt = {
-      linux = pkgs.util-linux;
-      darwin = pkgs.getopt;
-    };
-    fdisk = {
-      linux = pkgs.util-linux;
-      darwin = pkgs.darwin.diskdev_cmds;
-    };
-    fsck = {
-      linux = pkgs.util-linux;
-      darwin = pkgs.darwin.diskdev_cmds;
-    };
-    hexdump = {
-      linux = pkgs.util-linux;
-      darwin = pkgs.darwin.shell_cmds;
-    };
-    hostname = {
-      linux = pkgs.nettools;
-      darwin = pkgs.darwin.shell_cmds;
-    };
-    ifconfig = {
-      linux = pkgs.nettools;
-      darwin = pkgs.darwin.network_cmds;
-    };
-    killall = {
-      linux = pkgs.psmisc;
-      darwin = pkgs.darwin.shell_cmds;
-    };
-    locale = {
-      linux = pkgs.glibc;
-      darwin = pkgs.netbsd.locale;
-    };
-    logger = {
-      linux = pkgs.util-linux;
-    };
-    more = {
-      linux = pkgs.util-linux;
-      darwin = more_compat;
-    };
-    mount = {
-      linux = pkgs.util-linux;
-      darwin = pkgs.darwin.diskdev_cmds;
-    };
-    netstat = {
-      linux = pkgs.nettools;
-      darwin = pkgs.darwin.network_cmds;
-    };
-    ping = {
-      linux = pkgs.iputils;
-      darwin = pkgs.darwin.network_cmds;
-    };
-    ps = {
-      linux = pkgs.procps;
-      darwin = pkgs.darwin.ps;
-    };
-    quota = {
-      linux = pkgs.linuxquota;
-      darwin = pkgs.darwin.diskdev_cmds;
-    };
-    route = {
-      linux = pkgs.nettools;
-      darwin = pkgs.darwin.network_cmds;
-    };
-    script = {
-      linux = pkgs.util-linux;
-      darwin = pkgs.darwin.shell_cmds;
-    };
-    sysctl = {
-      linux = pkgs.procps;
-      darwin = pkgs.darwin.system_cmds;
-    };
-    top = {
-      linux = pkgs.procps;
-      darwin = pkgs.darwin.top;
-    };
-    umount = {
-      linux = pkgs.util-linux;
-      darwin = pkgs.darwin.diskdev_cmds;
-    };
-    whereis = {
-      linux = pkgs.util-linux;
-      darwin = pkgs.darwin.shell_cmds;
-    };
-    wall = {
-      linux = pkgs.util-linux;
-    };
-    watch = {
-      linux = pkgs.procps;
-
-      # watch is the only command from procps that builds currently on
-      # Darwin. Unfortunately no other implementations exist currently!
-      darwin = pkgs.callPackage ../os-specific/linux/procps-ng {};
-    };
-    write = {
-      linux = pkgs.util-linux;
-      darwin = pkgs.darwin.basic_cmds;
-    };
-    xxd = {
-      linux = pkgs.vim;
-      darwin = pkgs.vim;
-    };
-  };
-
-  makeCompat = pname: paths:
-    buildEnv {
-      name = "${pname}-${version}";
-      inherit paths;
-    };
-
-  # Compatibility derivations
-  # Provided for old usage of these commands.
-  compat = with bins; lib.mapAttrs makeCompat {
-    procps = [ ps sysctl top watch ];
-    util-linux = [ fsck fdisk getopt hexdump mount
-                  script umount whereis write col column ];
-    nettools = [ arp hostname ifconfig netstat route ];
-  };
-in bins // compat
diff --git a/pkgs/top-level/unixtools.nix b/pkgs/top-level/unixtools.nix
new file mode 100644
index 000000000000..b4f708ad5651
--- /dev/null
+++ b/pkgs/top-level/unixtools.nix
@@ -0,0 +1,195 @@
+{ pkgs, buildEnv, runCommand, lib, stdenv }:
+
+# These are some unix tools that are commonly included in the /usr/bin
+# and /usr/sbin directory under more normal distributions. Along with
+# coreutils, these are commonly assumed to be available by build
+# systems, but we can't assume they are available. In Nix, we list
+# each program by name directly through this unixtools attribute.
+
+# You should always try to use single binaries when available. For
+# instance, if your program needs to use "ps", just list it as a build
+# input, not "procps" which requires Linux.
+
+with lib;
+
+let
+  version = "1003.1-2008";
+
+  singleBinary = cmd: providers: let
+      provider = providers.${stdenv.hostPlatform.parsed.kernel.name} or providers.linux;
+      bin = "${getBin provider}/bin/${cmd}";
+      manpage = "${getOutput "man" provider}/share/man/man1/${cmd}.1.gz";
+    in runCommand "${cmd}-${version}" {
+      meta = {
+        priority = 10;
+        platforms = lib.platforms.${stdenv.hostPlatform.parsed.kernel.name} or lib.platforms.all;
+      };
+      passthru = { inherit provider; };
+      preferLocalBuild = true;
+    } ''
+      if ! [ -x ${bin} ]; then
+        echo Cannot find command ${cmd}
+        exit 1
+      fi
+
+      mkdir -p $out/bin
+      ln -s ${bin} $out/bin/${cmd}
+
+      if [ -f ${manpage} ]; then
+        mkdir -p $out/share/man/man1
+        ln -s ${manpage} $out/share/man/man1/${cmd}.1.gz
+      fi
+    '';
+
+  # more is unavailable in darwin
+  # so we just use less
+  more_compat = runCommand "more-${version}" {} ''
+    mkdir -p $out/bin
+    ln -s ${pkgs.less}/bin/less $out/bin/more
+  '';
+
+  bins = mapAttrs singleBinary {
+    # singular binaries
+    arp = {
+      linux = pkgs.nettools;
+      darwin = pkgs.darwin.network_cmds;
+    };
+    col = {
+      linux = pkgs.util-linux;
+      darwin = pkgs.darwin.text_cmds;
+    };
+    column = {
+      linux = pkgs.util-linux;
+      darwin = pkgs.netbsd.column;
+    };
+    eject = {
+      linux = pkgs.util-linux;
+    };
+    getconf = {
+      linux = if stdenv.hostPlatform.libc == "glibc" then pkgs.stdenv.cc.libc
+              else pkgs.netbsd.getconf;
+      darwin = pkgs.darwin.system_cmds;
+    };
+    getent = {
+      linux = if stdenv.hostPlatform.libc == "glibc" then pkgs.stdenv.cc.libc
+              else pkgs.netbsd.getent;
+      darwin = pkgs.netbsd.getent;
+    };
+    getopt = {
+      linux = pkgs.util-linux;
+      darwin = pkgs.getopt;
+    };
+    fdisk = {
+      linux = pkgs.util-linux;
+      darwin = pkgs.darwin.diskdev_cmds;
+    };
+    fsck = {
+      linux = pkgs.util-linux;
+      darwin = pkgs.darwin.diskdev_cmds;
+    };
+    hexdump = {
+      linux = pkgs.util-linux;
+      darwin = pkgs.darwin.shell_cmds;
+    };
+    hostname = {
+      linux = pkgs.nettools;
+      darwin = pkgs.darwin.shell_cmds;
+    };
+    ifconfig = {
+      linux = pkgs.nettools;
+      darwin = pkgs.darwin.network_cmds;
+    };
+    killall = {
+      linux = pkgs.psmisc;
+      darwin = pkgs.darwin.shell_cmds;
+    };
+    locale = {
+      linux = pkgs.glibc;
+      darwin = pkgs.netbsd.locale;
+    };
+    logger = {
+      linux = pkgs.util-linux;
+    };
+    more = {
+      linux = pkgs.util-linux;
+      darwin = more_compat;
+    };
+    mount = {
+      linux = pkgs.util-linux;
+      darwin = pkgs.darwin.diskdev_cmds;
+    };
+    netstat = {
+      linux = pkgs.nettools;
+      darwin = pkgs.darwin.network_cmds;
+    };
+    ping = {
+      linux = pkgs.iputils;
+      darwin = pkgs.darwin.network_cmds;
+    };
+    ps = {
+      linux = pkgs.procps;
+      darwin = pkgs.darwin.ps;
+    };
+    quota = {
+      linux = pkgs.linuxquota;
+      darwin = pkgs.darwin.diskdev_cmds;
+    };
+    route = {
+      linux = pkgs.nettools;
+      darwin = pkgs.darwin.network_cmds;
+    };
+    script = {
+      linux = pkgs.util-linux;
+      darwin = pkgs.darwin.shell_cmds;
+    };
+    sysctl = {
+      linux = pkgs.procps;
+      darwin = pkgs.darwin.system_cmds;
+    };
+    top = {
+      linux = pkgs.procps;
+      darwin = pkgs.darwin.top;
+    };
+    umount = {
+      linux = pkgs.util-linux;
+      darwin = pkgs.darwin.diskdev_cmds;
+    };
+    whereis = {
+      linux = pkgs.util-linux;
+      darwin = pkgs.darwin.shell_cmds;
+    };
+    wall = {
+      linux = pkgs.util-linux;
+    };
+    watch = {
+      linux = pkgs.procps;
+
+      # watch is the only command from procps that builds currently on
+      # Darwin. Unfortunately no other implementations exist currently!
+      darwin = pkgs.callPackage ../os-specific/linux/procps-ng {};
+    };
+    write = {
+      linux = pkgs.util-linux;
+      darwin = pkgs.darwin.basic_cmds;
+    };
+    xxd = {
+      linux = pkgs.vim;
+      darwin = pkgs.vim;
+    };
+  };
+
+  makeCompat = pname: paths:
+    buildEnv {
+      name = "${pname}-${version}";
+      inherit paths;
+    };
+
+  # Compatibility derivations
+  # Provided for old usage of these commands.
+  compat = with bins; lib.mapAttrs makeCompat {
+    procps = [ ps sysctl top watch ];
+    util-linux = [ fsck fdisk getopt hexdump mount
+                  script umount whereis write col column ];
+    nettools = [ arp hostname ifconfig netstat route ];
+  };
+in bins // compat
