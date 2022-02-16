From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/orjail: Add module for orjail
Date: Wed, 16 Feb 2022 16:01:20 +0000
Message-ID: <160341.patch.06fa9d05515a@nixpkgs.nixlore.dev>
In-Reply-To: <160341@nixpkgs.nixlore.dev>
References: <160341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160341/commits/06fa9d05515a273cbaa412a10706401430f6196f
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../from_md/release-notes/rl-2205.section.xml |   8 ++
 .../manual/release-notes/rl-2205.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/programs/orjail/orjail.nix      | 105 ++++++++++++++++++
 .../programs/orjail/orjail_wrapper.patch      |  32 ++++++
 pkgs/tools/security/orjail/default.nix        |  26 +++--
 6 files changed, 165 insertions(+), 9 deletions(-)
 create mode 100644 nixos/modules/programs/orjail/orjail.nix
 create mode 100644 nixos/modules/programs/orjail/orjail_wrapper.patch

diff --git a/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml
index ab0edcebc679..9e65aecd13ec 100644
--- a/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml
+++ b/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml
@@ -387,6 +387,14 @@
           <link xlink:href="options.html#opt-services.ethercalc.enable">services.ethercalc</link>.
         </para>
       </listitem>
+      <listitem>
+        <para>
+          <link xlink:href="https://orjail.github.io/">orjail</link>,
+          wrapper for tunneling applications through the Tor online
+          anonymity network. Available as
+          <link xlink:href="options.html#opt-programs.orjail.enable">programs.orjail</link>.
+        </para>
+      </listitem>
       <listitem>
         <para>
           <link xlink:href="https://nbd.sourceforge.io/">nbd</link>, a
diff --git a/nixos/doc/manual/release-notes/rl-2205.section.md b/nixos/doc/manual/release-notes/rl-2205.section.md
index af65ae461312..9850b086b680 100644
--- a/nixos/doc/manual/release-notes/rl-2205.section.md
+++ b/nixos/doc/manual/release-notes/rl-2205.section.md
@@ -117,6 +117,8 @@ In addition to numerous new and upgraded packages, this release has the followin
 - [ethercalc](https://github.com/audreyt/ethercalc), an online collaborative
   spreadsheet. Available as [services.ethercalc](options.html#opt-services.ethercalc.enable).
 
+- [orjail](https://orjail.github.io/), wrapper for tunneling applications through the Tor online anonymity network. Available as [programs.orjail](options.html#opt-programs.orjail.enable).
+
 - [nbd](https://nbd.sourceforge.io/), a Network Block Device server. Available as [services.nbd](options.html#opt-services.nbd.server.enable).
 
 - [nix-ld](https://github.com/Mic92/nix-ld), Run unpatched dynamic binaries on NixOS. Available as [programs.nix-ld](options.html#opt-programs.nix-ld.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index b3efa5d5e6fd..7987187fee4c 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -193,6 +193,7 @@
   ./programs/npm.nix
   ./programs/noisetorch.nix
   ./programs/oblogout.nix
+  ./programs/orjail/orjail.nix
   ./programs/pantheon-tweaks.nix
   ./programs/partition-manager.nix
   ./programs/plotinus.nix
diff --git a/nixos/modules/programs/orjail/orjail.nix b/nixos/modules/programs/orjail/orjail.nix
new file mode 100644
index 000000000000..eae9ac3d65a2
--- /dev/null
+++ b/nixos/modules/programs/orjail/orjail.nix
@@ -0,0 +1,105 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  cfg = config.programs.orjail;
+
+  wrappedBins = pkgs.runCommand "orjail-wrapped-binaries"
+    { preferLocalBuild = true;
+      allowSubstitutes = false;
+    }
+    ''
+      mkdir -p $out/bin
+      ${lib.concatStringsSep "\n" (lib.mapAttrsToList (command: value:
+      let
+        opts = if builtins.isAttrs value
+        then value
+        else { executable = value; extraArgs = []; };
+        args = lib.escapeShellArgs ( opts.extraArgs );
+      in
+      ''
+        cat <<_EOF >$out/bin/${command}
+        #! ${pkgs.runtimeShell}
+        exec ${pkgs.orjailWrapper}/bin/orjail ${args} ${toString opts.executable} "\$@"
+        _EOF
+        chmod 0755 $out/bin/${command}
+      '') cfg.wrappedBinaries)}
+    '';
+
+in {
+  options.programs.orjail = {
+    enable = mkEnableOption "orjail";
+
+    wrappedBinaries = mkOption {
+      type = types.attrsOf (types.either types.path (types.submodule {
+        options = {
+          executable = mkOption {
+            type = types.path;
+            description = "Executable to run through Tor";
+            example = literalExpression ''"''${lib.getBin pkgs.firefox}/bin/firefox"'';
+          };
+          extraArgs = mkOption {
+            type = types.listOf types.str;
+            default = [];
+            description = "Extra arguments to pass to orjail";
+            example = [ "-f" ];
+          };
+        };
+      }));
+      default = {};
+      example = literalExpression ''
+        {
+          firefox = {
+            executable = "''${lib.getBin pkgs.firefox}/bin/firefox";
+          };
+          mpv = {
+            executable = "''${lib.getBin pkgs.mpv}/bin/mpv";
+          };
+        }
+      '';
+      description = ''
+        Wrap the binaries in orjail and place them in the global path.
+        </para>
+        <para>
+        You will get file collisions if you put the actual application binary in
+        the global environment (such as by adding the application package to
+        <code>environment.systemPackages</code>), and applications started via
+        .desktop files are not wrapped if they specify the absolute path to the
+        binary.
+      '';
+    };
+  };
+
+  config = mkIf cfg.enable {
+
+    programs.firejail.enable = true;
+
+    nixpkgs.overlays = [
+      (self: super: {
+        orjailWrapper = super.orjail.overrideAttrs (old: {
+	  patches = (old.patches or []) ++ [
+  	    ./orjail_wrapper.patch
+          ];
+        });
+      })
+    ];
+
+    environment.systemPackages = [ pkgs.orjail ] ++ [ wrappedBins ];
+
+    systemd = {
+      services.orjail = {
+        wantedBy = [ "multi-user.target" ];
+        description = "Orjail Service";
+        after = [ "network.target" ];
+        serviceConfig = {
+	  Type = "oneshot";
+	  ExecStart = "${pkgs.orjailWrapper}/bin/orjail -v -f -k :";
+	};
+      };
+    };
+
+  };
+
+  meta.maintainers = with maintainers; [ onny ];
+}
diff --git a/nixos/modules/programs/orjail/orjail_wrapper.patch b/nixos/modules/programs/orjail/orjail_wrapper.patch
new file mode 100644
index 000000000000..aa2e26d08bd4
--- /dev/null
+++ b/nixos/modules/programs/orjail/orjail_wrapper.patch
@@ -0,0 +1,32 @@
+diff --git a/usr/sbin/orjail b/usr/sbin/orjail
+index ee0e58a..7167105 100755
+--- a/usr/sbin/orjail
++++ b/usr/sbin/orjail
+@@ -404,13 +404,10 @@ while [[ $# -gt 0 ]]; do
+   shift
+ done
+ 
+-if [[ $EUID -ne 0 ]]; then
+-   die "$DEFAULTNAME must be run as root."
+-fi
+-
+ TORBIN=$(command -v tor)
++tor
+ if ! [ -x "$TORBIN" ]; then
+-  die "Can't locate tor executable.";
++  die "Can't locate $TORBIN tor executable.";
+ fi
+ 
+ # No arguments, no party
+@@ -436,9 +433,9 @@ for cmd in ip iptables bc mkdir chown grep $FIREJAILBIN ${SUDOBIN:-su}; do
+ done
+ ! [ 0 = $err ] && exit $err
+ 
+-FIREJAILBIN=
++FIREJAILBIN=/run/wrappers/bin/firejail
+ if [ $USEFIREJAIL = y ]; then
+-  firejail_version=$(firejail --version | grep -io "9.[0-9]\\{2\\}")
++  firejail_version=$($FIREJAILBIN --version | grep -io "9.[0-9]\\{2\\}")
+   if [[ $(echo "$firejail_version>9.44" | bc) -eq 0 ]]; then
+ 	  die "orjail requires at least firejail 0.9.44.10 to run."
+   fi
diff --git a/pkgs/tools/security/orjail/default.nix b/pkgs/tools/security/orjail/default.nix
index adcbf5ae4f9f..4cd7ecf170b2 100644
--- a/pkgs/tools/security/orjail/default.nix
+++ b/pkgs/tools/security/orjail/default.nix
@@ -2,14 +2,21 @@
 , stdenv
 , fetchFromGitHub
 , tor
-, firejail
 , iptables
 , makeWrapper
+, ncurses
+, coreutils-full
+, iproute2
+, bc
+, gnugrep
+, sudo
+, procps
+, findutils
 }:
 
 stdenv.mkDerivation rec {
   pname = "orjail";
-  version = "1.1";
+  version = "1.2";
 
   src = fetchFromGitHub {
     owner = pname;
@@ -32,17 +39,18 @@ stdenv.mkDerivation rec {
   ];
 
   postInstall = ''
-    # Specify binary paths: tor, firejail, iptables
     # mktemp fails with /tmp path prefix, will work without it anyway
+    # This issue is already fixed upstream and will be solved in versions
+    # later than 1.1.
     # https://github.com/orjail/orjail/issues/78
-    # firejail will fail reading /etc/hosts, therefore remove --hostname arg
-    # https://github.com/netblue30/firejail/issues/2758
     substituteInPlace $out/bin/orjail \
-      --replace ''$'TORBIN=\n' ''$'TORBIN=${tor}/bin/tor\n' \
-      --replace ''$'FIREJAILBIN=\n' ''$'FIREJAILBIN=${firejail}/bin/firejail\n' \
-      --replace 'iptables -' '${iptables}/bin/iptables -' \
       --replace 'mktemp /tmp/' 'mktemp ' \
-      --replace '--hostname=host ' ""
+
+    wrapProgram $out/bin/orjail \
+      --prefix PATH : ${lib.makeBinPath [
+        ncurses coreutils-full tor iptables iproute2 gnugrep bc
+        sudo procps findutils
+      ]}
   '';
 
   meta = with lib; {
