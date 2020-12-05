From: "Ivan Kovnatsky" <sevenfourk@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/manual: small formatting improvements
Date: Sat, 05 Dec 2020 12:48:00 +0000
Message-ID: <105969.patch.4c812ea569d9@nixpkgs.nixlore.dev>
In-Reply-To: <105969@nixpkgs.nixlore.dev>
References: <105969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105969/commits/4c812ea569d9fc127666e1cb42319de63ac24c42
X-GitHub-Login: ivankovnatsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/configuration/gpu-accel.xml  | 46 +++++++--------
 .../doc/manual/configuration/linux-kernel.xml | 48 ++++++++--------
 nixos/doc/manual/configuration/profiles.xml   |  6 +-
 nixos/doc/manual/configuration/subversion.xml | 51 ++++++++---------
 nixos/doc/manual/configuration/x-windows.xml  | 14 ++---
 nixos/doc/manual/development/assertions.xml   | 14 ++---
 .../manual/development/freeform-modules.xml   |  3 +-
 nixos/doc/manual/development/option-types.xml |  3 +-
 .../manual/development/settings-options.xml   |  1 -
 .../development/writing-nixos-tests.xml       |  4 +-
 nixos/modules/services/backup/borgbackup.xml  | 52 ++++++++---------
 .../modules/services/databases/postgresql.xml | 56 +++++++++----------
 nixos/modules/services/desktops/flatpak.xml   |  2 +-
 .../monitoring/prometheus/exporters.xml       | 24 ++++----
 .../modules/services/networking/yggdrasil.xml |  1 -
 15 files changed, 158 insertions(+), 167 deletions(-)

diff --git a/nixos/doc/manual/configuration/gpu-accel.xml b/nixos/doc/manual/configuration/gpu-accel.xml
index 3695a5ff445a..18c8399dbc10 100644
--- a/nixos/doc/manual/configuration/gpu-accel.xml
+++ b/nixos/doc/manual/configuration/gpu-accel.xml
@@ -72,9 +72,10 @@ Platform Vendor      Advanced Micro Devices, Inc.</screen>
        <xref linkend="opt-hardware.opengl.extraPackages"/> enables OpenCL
        support:
 
-       <programlisting><xref linkend="opt-hardware.opengl.extraPackages"/> = [
-         rocm-opencl-icd
-       ];</programlisting>
+       <programlisting>
+<xref linkend="opt-hardware.opengl.extraPackages"/> = [
+  rocm-opencl-icd
+];</programlisting>
       </para>
     </section>
 
@@ -100,9 +101,10 @@ Platform Vendor      Advanced Micro Devices, Inc.</screen>
        support. For example, for Gen8 and later GPUs, the following
        configuration can be used:
 
-      <programlisting><xref linkend="opt-hardware.opengl.extraPackages"/> = [
-        intel-compute-runtime
-      ];</programlisting>
+       <programlisting>
+<xref linkend="opt-hardware.opengl.extraPackages"/> = [
+  intel-compute-runtime
+];</programlisting>
 
       </para>
     </section>
@@ -182,22 +184,22 @@ GPU1:
        available for applications and lets them choose. A specific driver can
        be forced as follows:
 
-       <programlisting><xref linkend="opt-hardware.opengl.extraPackages"/> = [
-         pkgs.<package>amdvlk</package>
-       ];
-
-       # To enable Vulkan support for 32-bit applications, also add:
-       <xref linkend="opt-hardware.opengl.extraPackages32"/> = [
-         pkgs.driversi686Linux.<package>amdvlk</package>
-       ];
-
-       # For amdvlk
-       <xref linkend="opt-environment.variables"/>.VK_ICD_FILENAMES =
-          "/run/opengl-driver/share/vulkan/icd.d/amd_icd64.json";
-       # For radv
-       <xref linkend="opt-environment.variables"/>.VK_ICD_FILENAMES =
-         "/run/opengl-driver/share/vulkan/icd.d/radeon_icd.x86_64.json";
-       </programlisting>
+       <programlisting>
+<xref linkend="opt-hardware.opengl.extraPackages"/> = [
+  pkgs.<package>amdvlk</package>
+];
+
+# To enable Vulkan support for 32-bit applications, also add:
+<xref linkend="opt-hardware.opengl.extraPackages32"/> = [
+  pkgs.driversi686Linux.<package>amdvlk</package>
+];
+
+# For amdvlk
+<xref linkend="opt-environment.variables"/>.VK_ICD_FILENAMES =
+   "/run/opengl-driver/share/vulkan/icd.d/amd_icd64.json";
+# For radv
+<xref linkend="opt-environment.variables"/>.VK_ICD_FILENAMES =
+  "/run/opengl-driver/share/vulkan/icd.d/radeon_icd.x86_64.json";</programlisting>
       </para>
     </section>
   </section>
diff --git a/nixos/doc/manual/configuration/linux-kernel.xml b/nixos/doc/manual/configuration/linux-kernel.xml
index dbdcc9414954..d73f064cea38 100644
--- a/nixos/doc/manual/configuration/linux-kernel.xml
+++ b/nixos/doc/manual/configuration/linux-kernel.xml
@@ -75,20 +75,18 @@ nixpkgs.config.packageOverrides = pkgs:
    via the <literal>configfile</literal> setting of
    <literal>linuxManualConfig</literal>:
 <screen><![CDATA[
-  custom-kernel = super.linuxManualConfig {
-    inherit (super) stdenv hostPlatform;
-    inherit (linux_4_9) src;
-    version = "${linux_4_9.version}-custom";
+custom-kernel = super.linuxManualConfig {
+  inherit (super) stdenv hostPlatform;
+  inherit (linux_4_9) src;
+  version = "${linux_4_9.version}-custom";
 
-    configfile = /home/me/my_kernel_config;
-    allowImportFromDerivation = true;
-  };
-  ]]></screen>
+  configfile = /home/me/my_kernel_config;
+  allowImportFromDerivation = true;
+};]]></screen>
    You can edit the config with this snippet (by default <command>make
    menuconfig</command> won't work out of the box on nixos):
 <screen><![CDATA[
-      nix-shell -E 'with import <nixpkgs> {}; kernelToOverride.overrideAttrs (o: {nativeBuildInputs=o.nativeBuildInputs ++ [ pkgconfig ncurses ];})'
-  ]]></screen>
+nix-shell -E 'with import <nixpkgs> {}; kernelToOverride.overrideAttrs (o: {nativeBuildInputs=o.nativeBuildInputs ++ [ pkgconfig ncurses ];})']]></screen>
    or you can let nixpkgs generate the configuration. Nixpkgs generates it via
    answering the interactive kernel utility <command>make config</command>. The
    answers depend on parameters passed to
@@ -96,25 +94,23 @@ nixpkgs.config.packageOverrides = pkgs:
    can influence by overriding <literal>extraConfig, autoModules,
    modDirVersion, preferBuiltin, extraConfig</literal>).
 <screen><![CDATA[
+mptcp93.override ({
+  name="mptcp-local";
 
-  mptcp93.override ({
-      name="mptcp-local";
-
-      ignoreConfigErrors = true;
-      autoModules = false;
-      kernelPreferBuiltin = true;
+  ignoreConfigErrors = true;
+  autoModules = false;
+  kernelPreferBuiltin = true;
 
-      enableParallelBuilding = true;
+  enableParallelBuilding = true;
 
-      extraConfig = ''
-        DEBUG_KERNEL y
-        FRAME_POINTER y
-        KGDB y
-        KGDB_SERIAL_CONSOLE y
-        DEBUG_INFO y
-      '';
-    });
-  ]]></screen>
+  extraConfig = ''
+    DEBUG_KERNEL y
+    FRAME_POINTER y
+    KGDB y
+    KGDB_SERIAL_CONSOLE y
+    DEBUG_INFO y
+  '';
+});]]></screen>
   </para>
  </section>
  <section xml:id="sec-linux-config-developing-modules">
diff --git a/nixos/doc/manual/configuration/profiles.xml b/nixos/doc/manual/configuration/profiles.xml
index 9d08f7f7bed2..f1e369efb57a 100644
--- a/nixos/doc/manual/configuration/profiles.xml
+++ b/nixos/doc/manual/configuration/profiles.xml
@@ -13,9 +13,9 @@
   <filename>/etc/configuration.nix</filename> as such:
  </para>
 <programlisting>
-  imports = [
-   &lt;nixpkgs/nixos/modules/profiles/profile-name.nix&gt;
-  ];
+imports = [
+  &lt;nixpkgs/nixos/modules/profiles/profile-name.nix&gt;
+];
 </programlisting>
  <para>
   Even if some of these profiles seem only useful in the context of install
diff --git a/nixos/doc/manual/configuration/subversion.xml b/nixos/doc/manual/configuration/subversion.xml
index 940d63cc4e6d..88a76eed8c39 100644
--- a/nixos/doc/manual/configuration/subversion.xml
+++ b/nixos/doc/manual/configuration/subversion.xml
@@ -36,9 +36,9 @@
 
     <para>
 <programlisting>
-  services.httpd.enable = true;
-  services.httpd.adminAddr = ...;
-  networking.firewall.allowedTCPPorts = [ 80 443 ];
+services.httpd.enable = true;
+services.httpd.adminAddr = ...;
+networking.firewall.allowedTCPPorts = [ 80 443 ];
 </programlisting>
     </para>
 
@@ -54,24 +54,25 @@
     <para>
 <programlisting>
 services.httpd.extraModules = [
-    # note that order is *super* important here
-    { name = "dav_svn"; path = "${pkgs.apacheHttpdPackages.subversion}/modules/mod_dav_svn.so"; }
-    { name = "authz_svn"; path = "${pkgs.apacheHttpdPackages.subversion}/modules/mod_authz_svn.so"; }
-  ];
-  services.httpd.virtualHosts = {
-    "svn" = {
-       hostName = HOSTNAME;
-       documentRoot = DOCUMENTROOT;
-       locations."/svn".extraConfig = ''
-           DAV svn
-           SVNParentPath REPO_PARENT
-           AuthzSVNAccessFile ACCESS_FILE
-           AuthName "SVN Repositories"
-           AuthType Basic
-           AuthUserFile PASSWORD_FILE
-           Require valid-user
-      '';
-    }
+  # note that order is *super* important here
+  { name = "dav_svn"; path = "${pkgs.apacheHttpdPackages.subversion}/modules/mod_dav_svn.so"; }
+  { name = "authz_svn"; path = "${pkgs.apacheHttpdPackages.subversion}/modules/mod_authz_svn.so"; }
+];
+
+services.httpd.virtualHosts = {
+  "svn" = {
+     hostName = HOSTNAME;
+     documentRoot = DOCUMENTROOT;
+     locations."/svn".extraConfig = ''
+         DAV svn
+         SVNParentPath REPO_PARENT
+         AuthzSVNAccessFile ACCESS_FILE
+         AuthName "SVN Repositories"
+         AuthType Basic
+         AuthUserFile PASSWORD_FILE
+         Require valid-user
+    '';
+}
 </programlisting>
     </para>
 
@@ -93,7 +94,7 @@ services.httpd.extraModules = [
     </para>
     <para>
 <screen>
-<prompt>$ </prompt> svn create REPO_NAME
+<prompt>$ </prompt>svn create REPO_NAME
 </screen>
     </para>
     <para>Repository files need to be accessible by
@@ -101,7 +102,7 @@ services.httpd.extraModules = [
     </para>
     <para>
 <screen>
-<prompt>$ </prompt> chown -R wwwrun:wwwrun REPO_PARENT
+<prompt>$ </prompt>chown -R wwwrun:wwwrun REPO_PARENT
 </screen>
     </para>
     <para>
@@ -109,7 +110,7 @@ services.httpd.extraModules = [
     </para>
     <para>
 <screen>
-<prompt>$ </prompt> htpasswd -cs PASSWORD_FILE USER_NAME
+<prompt>$ </prompt>htpasswd -cs PASSWORD_FILE USER_NAME
 </screen>
     </para>
     <para>
@@ -118,7 +119,7 @@ services.httpd.extraModules = [
     </para>
     <para>
 <screen>
-<prompt>$ </prompt> htpasswd -s PASSWORD_FILE USER_NAME
+<prompt>$ </prompt>htpasswd -s PASSWORD_FILE USER_NAME
 </screen>
     </para>
     <para>
diff --git a/nixos/doc/manual/configuration/x-windows.xml b/nixos/doc/manual/configuration/x-windows.xml
index b33f6cf82b52..09749d9dec4b 100644
--- a/nixos/doc/manual/configuration/x-windows.xml
+++ b/nixos/doc/manual/configuration/x-windows.xml
@@ -120,17 +120,17 @@
    Use the option <xref linkend="opt-services.xserver.videoDrivers"/> to set one.
    The recommended configuration for modern systems is:
 <programlisting>
-  <xref linkend="opt-services.xserver.videoDrivers"/> = [ "modesetting" ];
-  <xref linkend="opt-services.xserver.useGlamor"/> = true;
+<xref linkend="opt-services.xserver.videoDrivers"/> = [ "modesetting" ];
+<xref linkend="opt-services.xserver.useGlamor"/> = true;
 </programlisting>
    If you experience screen tearing no matter what, this configuration was
    reported to resolve the issue:
 <programlisting>
-  <xref linkend="opt-services.xserver.videoDrivers"/> = [ "intel" ];
-  <xref linkend="opt-services.xserver.deviceSection"/> = ''
-    Option "DRI" "2"
-    Option "TearFree" "true"
-  '';
+<xref linkend="opt-services.xserver.videoDrivers"/> = [ "intel" ];
+<xref linkend="opt-services.xserver.deviceSection"/> = ''
+  Option "DRI" "2"
+  Option "TearFree" "true"
+'';
 </programlisting>
    Note that this will likely downgrade the performance compared to
   <literal>modesetting</literal> or <literal>intel</literal> with DRI 3 (default).
diff --git a/nixos/doc/manual/development/assertions.xml b/nixos/doc/manual/development/assertions.xml
index 32f90cf2e7c4..8cbba12d7aa7 100644
--- a/nixos/doc/manual/development/assertions.xml
+++ b/nixos/doc/manual/development/assertions.xml
@@ -28,8 +28,7 @@
   </para>
 
 <programlisting>
-<![CDATA[
-{ config, lib, ... }:
+<![CDATA[{ config, lib, ... }:
 {
   config = lib.mkIf config.services.foo.enable {
     warnings =
@@ -39,9 +38,7 @@
                '' ]
       else [];
   }
-}
-]]>
-</programlisting>
+}]]></programlisting>
  </section>
 
  <section xml:id="sec-assertions-assertions">
@@ -57,8 +54,7 @@
   </para>
 
 <programlisting>
-<![CDATA[
-{ config, lib, ... }:
+<![CDATA[{ config, lib, ... }:
 {
   config = lib.mkIf config.services.syslogd.enable {
     assertions =
@@ -67,8 +63,6 @@
         }
       ];
   }
-}
-]]>
-</programlisting>
+}]]></programlisting>
  </section>
 </section>
diff --git a/nixos/doc/manual/development/freeform-modules.xml b/nixos/doc/manual/development/freeform-modules.xml
index 257e6b11bf01..0e3e01119063 100644
--- a/nixos/doc/manual/development/freeform-modules.xml
+++ b/nixos/doc/manual/development/freeform-modules.xml
@@ -50,8 +50,7 @@
 
   # Not allowed because the port option doesn't allow strings
   # settings.port = "443";
-}
- </programlisting>
+}</programlisting>
  </example>
  <note>
   <para>
diff --git a/nixos/doc/manual/development/option-types.xml b/nixos/doc/manual/development/option-types.xml
index 3d2191e2f3f3..e1da3ffa780c 100644
--- a/nixos/doc/manual/development/option-types.xml
+++ b/nixos/doc/manual/development/option-types.xml
@@ -87,8 +87,7 @@
   pkg.gcc = pkgs.gcc;
   pkg.hello = pkgs.hello;
   fun.fun = x: x + 2;
-}
-</programlisting>
+}</programlisting>
        </para>
       </example>
      </para>
diff --git a/nixos/doc/manual/development/settings-options.xml b/nixos/doc/manual/development/settings-options.xml
index c99c3af92f89..303ca91d8e6c 100644
--- a/nixos/doc/manual/development/settings-options.xml
+++ b/nixos/doc/manual/development/settings-options.xml
@@ -198,7 +198,6 @@ settings = lib.mkOption {
         Which port this service should listen on.
       '';
     };
-
   };
   default = {};
   description = ''
diff --git a/nixos/doc/manual/development/writing-nixos-tests.xml b/nixos/doc/manual/development/writing-nixos-tests.xml
index cab4c067e0d3..0c5aaf5f53b9 100644
--- a/nixos/doc/manual/development/writing-nixos-tests.xml
+++ b/nixos/doc/manual/development/writing-nixos-tests.xml
@@ -11,10 +11,10 @@
 import ./make-test-python.nix {
 
   # Either the configuration of a single machine:
-  machine =
+  machine = {
     { config, pkgs, ... }:
     { <replaceable>configuration…</replaceable>
-    };
+  };
 
   # Or a set of machines:
   nodes =
diff --git a/nixos/modules/services/backup/borgbackup.xml b/nixos/modules/services/backup/borgbackup.xml
index 8f623c936568..3f57fbc964df 100644
--- a/nixos/modules/services/backup/borgbackup.xml
+++ b/nixos/modules/services/backup/borgbackup.xml
@@ -38,21 +38,21 @@
    is:
 <programlisting>
 {
-    opt.services.borgbackup.jobs = {
-      { rootBackup = {
-          paths = "/";
-          exclude = [ "/nix" "/path/to/local/repo" ];
-          repo = "/path/to/local/repo";
-          doInit = true;
-          encryption = {
-            mode = "repokey";
-            passphrase = "secret";
-          };
-          compression = "auto,lzma";
-          startAt = "weekly";
+  opt.services.borgbackup.jobs = {
+    { rootBackup = {
+        paths = "/";
+        exclude = [ "/nix" "/path/to/local/repo" ];
+        repo = "/path/to/local/repo";
+        doInit = true;
+        encryption = {
+          mode = "repokey";
+          passphrase = "secret";
         };
-      }
-    };
+        compression = "auto,lzma";
+        startAt = "weekly";
+      };
+    }
+  };
 }</programlisting>
   </para>
   <warning>
@@ -170,18 +170,20 @@ sudo borg init --encryption=repokey-blake2  \
 <para>Add it to your NixOS configuration, e.g.
 <programlisting>
 {
-    services.borgbackup.jobs = {
+  services.borgbackup.jobs = {
     my_Remote_Backup = {
-        paths = [ "/" ];
-        exclude = [ "/nix" "'**/.cache'" ];
-        repo =  "zzz2aaaaa@zzz2aaaaa.repo.borgbase.com:repo";
-          encryption = {
-          mode = "repokey-blake2";
-          passCommand = "cat /run/keys/borgbackup_passphrase";
-        };
-        BORG_RSH = "ssh -i /run/keys/id_ed25519_borgbase";
-        compression = "auto,lzma";
-        startAt = "daily";
+      paths = [ "/" ];
+      exclude = [ "/nix" "'**/.cache'" ];
+
+      repo = "zzz2aaaaa@zzz2aaaaa.repo.borgbase.com:repo";
+        encryption = {
+        mode = "repokey-blake2";
+        passCommand = "cat /run/keys/borgbackup_passphrase";
+      };
+
+      BORG_RSH = "ssh -i /run/keys/id_ed25519_borgbase";
+      compression = "auto,lzma";
+      startAt = "daily";
     };
   };
 }}</programlisting>
diff --git a/nixos/modules/services/databases/postgresql.xml b/nixos/modules/services/databases/postgresql.xml
index 07af4c937f03..0443c92a8c4d 100644
--- a/nixos/modules/services/databases/postgresql.xml
+++ b/nixos/modules/services/databases/postgresql.xml
@@ -55,34 +55,34 @@ Type "help" for help.
   <para>
    Major PostgreSQL upgrade requires PostgreSQL downtime and a few imperative steps to be called. To simplify this process, use the following NixOS module:
 <programlisting>
-  containers.temp-pg.config.services.postgresql = {
-    enable = true;
-    package = pkgs.postgresql_12;
-    ## set a custom new dataDir
-    # dataDir = "/some/data/dir";
-  };
-  environment.systemPackages =
-    let newpg = config.containers.temp-pg.config.services.postgresql;
-    in [
-      (pkgs.writeScriptBin "upgrade-pg-cluster" ''
-        set -x
-        export OLDDATA="${config.services.postgresql.dataDir}"
-        export NEWDATA="${newpg.dataDir}"
-        export OLDBIN="${config.services.postgresql.package}/bin"
-        export NEWBIN="${newpg.package}/bin"
-
-        install -d -m 0700 -o postgres -g postgres "$NEWDATA"
-        cd "$NEWDATA"
-        sudo -u postgres $NEWBIN/initdb -D "$NEWDATA"
-
-        systemctl stop postgresql    # old one
-
-        sudo -u postgres $NEWBIN/pg_upgrade \
-          --old-datadir "$OLDDATA" --new-datadir "$NEWDATA" \
-          --old-bindir $OLDBIN --new-bindir $NEWBIN \
-          "$@"
-      '')
-    ];
+containers.temp-pg.config.services.postgresql = {
+  enable = true;
+  package = pkgs.postgresql_12;
+  ## set a custom new dataDir
+  # dataDir = "/some/data/dir";
+};
+environment.systemPackages =
+  let newpg = config.containers.temp-pg.config.services.postgresql;
+  in [
+    (pkgs.writeScriptBin "upgrade-pg-cluster" ''
+      set -x
+      export OLDDATA="${config.services.postgresql.dataDir}"
+      export NEWDATA="${newpg.dataDir}"
+      export OLDBIN="${config.services.postgresql.package}/bin"
+      export NEWBIN="${newpg.package}/bin"
+
+      install -d -m 0700 -o postgres -g postgres "$NEWDATA"
+      cd "$NEWDATA"
+      sudo -u postgres $NEWBIN/initdb -D "$NEWDATA"
+
+      systemctl stop postgresql    # old one
+
+      sudo -u postgres $NEWBIN/pg_upgrade \
+        --old-datadir "$OLDDATA" --new-datadir "$NEWDATA" \
+        --old-bindir $OLDBIN --new-bindir $NEWBIN \
+        "$@"
+    '')
+  ];
 </programlisting>
   </para>
 
diff --git a/nixos/modules/services/desktops/flatpak.xml b/nixos/modules/services/desktops/flatpak.xml
index 8f080b250228..11fc2359cbac 100644
--- a/nixos/modules/services/desktops/flatpak.xml
+++ b/nixos/modules/services/desktops/flatpak.xml
@@ -20,7 +20,7 @@
   To enable Flatpak, add the following to your
   <filename>configuration.nix</filename>:
 <programlisting>
-  <xref linkend="opt-services.flatpak.enable"/> = true;
+<xref linkend="opt-services.flatpak.enable"/> = true;
 </programlisting>
  </para>
  <para>
diff --git a/nixos/modules/services/monitoring/prometheus/exporters.xml b/nixos/modules/services/monitoring/prometheus/exporters.xml
index c2d4b05996a4..d4001d8dd54a 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters.xml
+++ b/nixos/modules/services/monitoring/prometheus/exporters.xml
@@ -17,18 +17,18 @@
    exporter</link>, it provides hardware and OS metrics from the host it's
    running on. The exporter could be configured as follows:
 <programlisting>
-  services.prometheus.exporters.node = {
-    enable = true;
-    enabledCollectors = [
-      "logind"
-      "systemd"
-    ];
-    disabledCollectors = [
-      "textfile"
-    ];
-    openFirewall = true;
-    firewallFilter = "-i br0 -p tcp -m tcp --dport 9100";
-  };
+services.prometheus.exporters.node = {
+  enable = true;
+  enabledCollectors = [
+    "logind"
+    "systemd"
+  ];
+  disabledCollectors = [
+    "textfile"
+  ];
+  openFirewall = true;
+  firewallFilter = "-i br0 -p tcp -m tcp --dport 9100";
+};
 </programlisting>
    It should now serve all metrics from the collectors that are explicitly
    enabled and the ones that are
diff --git a/nixos/modules/services/networking/yggdrasil.xml b/nixos/modules/services/networking/yggdrasil.xml
index c012cd4a9294..b0753649ad65 100644
--- a/nixos/modules/services/networking/yggdrasil.xml
+++ b/nixos/modules/services/networking/yggdrasil.xml
@@ -148,7 +148,6 @@ in
       networking.firewall.allowedTCPPorts = [ 80 ];
     };
   };
-
 }
 </programlisting>
       </para>
