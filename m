From: "williamvds" <william@williamvds.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] pihole: init at 5.18.2
Date: Wed, 05 Apr 2023 21:41:46 +0000
Message-ID: <224881.patch.473754524ad8@nixpkgs.nixlore.dev>
In-Reply-To: <224881@nixpkgs.nixlore.dev>
References: <224881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224881/commits/473754524ad8446858fd8ab88ae19af736793178
X-GitHub-Login: averyvigolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Which is the core admin script for pihole, which modifies the pihole-FTL and
gravity (DNS settings) database.

It requires quite a lot of patching to remove most of the hard-coded absolute
paths, and add the many dependencies the script has.

Patches also remove numerous unnecessary/unsupported operations from the script,
including reinstalling, uninstalling, and updating pihole, pihole-FTL, and
pihole-AdminLTE.

Some scripts also include the installation scripts for some utilities, so these
utils need to be copied over to the files which are included in the Nix package.
---
 .../pi/pihole/0001-NixOS-support.patch        |  98 +++++++
 ...atch-and-remove-unsupported-commands.patch |  83 ++++++
 .../0003-Add-DONT_RESTART_FTL-option.patch    |  47 ++++
 ...ve-cyclical-and-unnecessary-sourcing.patch |  37 +++
 pkgs/by-name/pi/pihole/package.nix            | 260 ++++++++++++++++++
 5 files changed, 525 insertions(+)
 create mode 100644 pkgs/by-name/pi/pihole/0001-NixOS-support.patch
 create mode 100644 pkgs/by-name/pi/pihole/0002-Patch-and-remove-unsupported-commands.patch
 create mode 100644 pkgs/by-name/pi/pihole/0003-Add-DONT_RESTART_FTL-option.patch
 create mode 100644 pkgs/by-name/pi/pihole/0004-Remove-cyclical-and-unnecessary-sourcing.patch
 create mode 100644 pkgs/by-name/pi/pihole/package.nix

diff --git a/pkgs/by-name/pi/pihole/0001-NixOS-support.patch b/pkgs/by-name/pi/pihole/0001-NixOS-support.patch
new file mode 100644
index 000000000000..7828e9bbc7ca
--- /dev/null
+++ b/pkgs/by-name/pi/pihole/0001-NixOS-support.patch
@@ -0,0 +1,98 @@
+From 3065a942c166717468dfe2b2f13237794d6b97b3 Mon Sep 17 00:00:00 2001
+From: williamvds <william@williamvds.me>
+Date: Sat, 1 Apr 2023 19:14:23 +0100
+Subject: [PATCH 1/4] NixOS support
+
+Workarounds required:
+- Don't use sudo to elevate to root. Rely on polkit and sensible permissions
+- Use systemctl for getting pihole-FTL's PID and restarting it
+---
+ advanced/Scripts/utils.sh | 18 ++++--------------
+ gravity.sh                |  4 ++--
+ pihole                    | 13 +------------
+ 3 files changed, 7 insertions(+), 28 deletions(-)
+
+diff --git a/advanced/Scripts/utils.sh b/advanced/Scripts/utils.sh
+index f655e56..75ffcba 100755
+--- a/advanced/Scripts/utils.sh
++++ b/advanced/Scripts/utils.sh
+@@ -129,19 +129,9 @@ getFTLPIDFile() {
+ # Example getFTLPID "/run/pihole-FTL.pid"
+ #######################
+ getFTLPID() {
+-    local FTL_PID_FILE="${1}"
+-    local FTL_PID
+-
+-    if [ -s "${FTL_PID_FILE}" ]; then
+-        # -s: FILE exists and has a size greater than zero
+-        FTL_PID="$(cat "${FTL_PID_FILE}")"
+-        # Exploit prevention: unset the variable if there is malicious content
+-        # Verify that the value read from the file is numeric
+-        expr "${FTL_PID}" : "[^[:digit:]]" > /dev/null && unset FTL_PID
++    pid=$(systemctl show --property MainPID --value pihole-ftl.service)
++    if [ "$pid" -eq 0 ]; then
++      pid=-1
+     fi
+-
+-    # If FTL is not running, or the PID file contains malicious stuff, substitute
+-    # negative PID to signal this
+-    FTL_PID=${FTL_PID:=-1}
+-    echo  "${FTL_PID}"
++    echo "$pid"
+ }
+diff --git a/gravity.sh b/gravity.sh
+index a415aa0..6f54f29 100755
+--- a/gravity.sh
++++ b/gravity.sh
+@@ -367,7 +367,7 @@ gravity_CheckDNSResolutionAvailable() {
+   fi
+ 
+   # Determine error output message
+-  if pgrep pihole-FTL &> /dev/null; then
++  if systemctl is-active --quiet pihole-ftl; then
+     echo -e "  ${CROSS} DNS resolution is currently unavailable"
+   else
+     echo -e "  ${CROSS} DNS service is not running"
+@@ -858,7 +858,7 @@ gravity_Cleanup() {
+   echo -e "${OVER}  ${TICK} ${str}"
+ 
+   # Only restart DNS service if offline
+-  if ! pgrep pihole-FTL &> /dev/null; then
++  if ! systemctl is-active --quiet pihole-ftl; then
+     "${PIHOLE_COMMAND}" restartdns
+     dnsWasOffline=true
+   fi
+diff --git a/pihole b/pihole
+index 1d9ad82..ae2d589 100755
+--- a/pihole
++++ b/pihole
+@@ -159,7 +159,7 @@ restartDNS() {
+     fi
+   else
+     # A full restart has been requested
+-    svc="service pihole-FTL restart"
++    svc="systemctl restart pihole-ftl.service"
+     str="Restarting DNS server"
+     icon="${TICK}"
+   fi
+@@ -547,17 +547,6 @@ case "${1}" in
+   *                             ) helpFunc;;
+ esac
+ 
+-# Must be root to use this tool
+-if [[ ! $EUID -eq 0 ]];then
+-  if [[ -x "$(command -v sudo)" ]]; then
+-    exec sudo bash "$0" "$@"
+-    exit $?
+-  else
+-    echo -e "  ${CROSS} sudo is needed to run pihole commands.  Please run this script as root or install sudo."
+-    exit 1
+-  fi
+-fi
+-
+ # Handle redirecting to specific functions based on arguments
+ case "${1}" in
+   "-w" | "whitelist"            ) listFunc "$@";;
+-- 
+2.40.1
+
diff --git a/pkgs/by-name/pi/pihole/0002-Patch-and-remove-unsupported-commands.patch b/pkgs/by-name/pi/pihole/0002-Patch-and-remove-unsupported-commands.patch
new file mode 100644
index 000000000000..cba4f37fadb4
--- /dev/null
+++ b/pkgs/by-name/pi/pihole/0002-Patch-and-remove-unsupported-commands.patch
@@ -0,0 +1,83 @@
+From 97da0068d79c93ef6df7caa084ac5ba408ebeb04 Mon Sep 17 00:00:00 2001
+From: williamvds <william@williamvds.me>
+Date: Sat, 1 Apr 2023 19:17:19 +0100
+Subject: [PATCH 2/4] Patch and remove unsupported commands
+
+Don't rely on sourcing the install script. Copy the required functions
+(valid_ip and valid_ip6) to the script that needs it.
+
+Remove some unsupported maintenance commands, particularly the ones which
+reinstall, update, and uninstall pihole. This is managed by NixOS, after all.
+---
+ advanced/Scripts/webpage.sh | 1 +
+ pihole                      | 9 +++++++--
+ 2 files changed, 8 insertions(+), 2 deletions(-)
+
+diff --git a/advanced/Scripts/webpage.sh b/advanced/Scripts/webpage.sh
+index 5ccdf73..011597b 100755
+--- a/advanced/Scripts/webpage.sh
++++ b/advanced/Scripts/webpage.sh
+@@ -603,6 +603,7 @@ Interfaces:
+ }
+ 
+ Teleporter() {
++    unsupportedFunc
+     local filename
+     filename="${args[2]}"
+     if [[ -z "${filename}" ]]; then
+diff --git a/pihole b/pihole
+index ae2d589..14c7746 100755
+--- a/pihole
++++ b/pihole
+@@ -61,6 +61,7 @@ debugFunc() {
+ }
+ 
+ flushFunc() {
++  unsupportedFunc
+   "${PI_HOLE_SCRIPT_DIR}"/piholeLogFlush.sh "$@"
+   exit 0
+ }
+@@ -71,6 +72,7 @@ arpFunc() {
+ }
+ 
+ updatePiholeFunc() {
++  unsupportedFunc
+   if [ -n "${DOCKER_VERSION}" ]; then
+     unsupportedFunc
+   else
+@@ -107,6 +109,7 @@ chronometerFunc() {
+ 
+ 
+ uninstallFunc() {
++  unsupportedFunc
+   if [ -n "${DOCKER_VERSION}" ]; then
+     unsupportedFunc
+   else
+@@ -401,6 +404,7 @@ tailFunc() {
+ }
+ 
+ piholeCheckoutFunc() {
++  unsupportedFunc
+   if [[ "$2" == "-h" ]] || [[ "$2" == "--help" ]]; then
+     echo "Usage: pihole checkout [repo] [branch]
+ Example: 'pihole checkout master' or 'pihole checkout core dev'
+@@ -445,13 +449,14 @@ tricorderFunc() {
+ }
+ 
+ updateCheckFunc() {
++  unsupportedFunc
+   "${PI_HOLE_SCRIPT_DIR}"/updatecheck.sh "$@"
+   exit 0
+ }
+ 
+ unsupportedFunc(){
+-  echo "Function not supported in Docker images"
+-  exit 0
++  echo "Function not supported in NixOS"
++  exit 1
+ }
+ 
+ helpFunc() {
+-- 
+2.40.1
+
diff --git a/pkgs/by-name/pi/pihole/0003-Add-DONT_RESTART_FTL-option.patch b/pkgs/by-name/pi/pihole/0003-Add-DONT_RESTART_FTL-option.patch
new file mode 100644
index 000000000000..060071b40339
--- /dev/null
+++ b/pkgs/by-name/pi/pihole/0003-Add-DONT_RESTART_FTL-option.patch
@@ -0,0 +1,47 @@
+From 0d2f5257c9ebb3a3f65dca2de4c81f13ea36e9ee Mon Sep 17 00:00:00 2001
+From: williamvds <william@williamvds.me>
+Date: Sat, 1 Apr 2023 19:30:46 +0100
+Subject: [PATCH 3/4] Add DONT_RESTART_FTL option
+
+To prevent the gravity script from restarting pihole-FTL when this is undesired.
+
+The pihole-FTL NixOS module uses a setup service that runs the gravity script
+before pihole-FTL is started. Restarting pihole-FTL in this setup service would
+cause an infinite loop.
+---
+ gravity.sh | 12 +++++++-----
+ 1 file changed, 7 insertions(+), 5 deletions(-)
+
+diff --git a/gravity.sh b/gravity.sh
+index 6f54f29..90a9671 100755
+--- a/gravity.sh
++++ b/gravity.sh
+@@ -857,10 +857,12 @@ gravity_Cleanup() {
+ 
+   echo -e "${OVER}  ${TICK} ${str}"
+ 
+-  # Only restart DNS service if offline
+-  if ! systemctl is-active --quiet pihole-ftl; then
+-    "${PIHOLE_COMMAND}" restartdns
+-    dnsWasOffline=true
++  if [[ ${DONT_RESTART_FTL:0} != 1 ]]; then
++      # Only restart DNS service if offline
++      if ! systemctl is-active --quiet pihole-ftl; then
++        "${PIHOLE_COMMAND}" restartdns
++        dnsWasOffline=true
++      fi
+   fi
+ 
+   # Print Pi-hole status if an error occurred
+@@ -1032,7 +1034,7 @@ chmod g+w "${piholeDir}" "${gravityDBfile}"
+ gravity_ShowCount
+ 
+ # Determine if DNS has been restarted by this instance of gravity
+-if [[ -z "${dnsWasOffline:-}" ]]; then
++if [[ -z "${dnsWasOffline:-}" && ${DONT_RESTART_FTL:0} != 1 ]]; then
+   "${PIHOLE_COMMAND}" restartdns reload
+ fi
+ 
+-- 
+2.40.1
+
diff --git a/pkgs/by-name/pi/pihole/0004-Remove-cyclical-and-unnecessary-sourcing.patch b/pkgs/by-name/pi/pihole/0004-Remove-cyclical-and-unnecessary-sourcing.patch
new file mode 100644
index 000000000000..3f0968b09b4b
--- /dev/null
+++ b/pkgs/by-name/pi/pihole/0004-Remove-cyclical-and-unnecessary-sourcing.patch
@@ -0,0 +1,37 @@
+From 4c2217e585d9df0e35546d28462166359cc3bf45 Mon Sep 17 00:00:00 2001
+From: williamvds <william@williamvds.me>
+Date: Thu, 27 Jul 2023 22:02:10 +0100
+Subject: [PATCH 4/4] Remove cyclical and unnecessary sourcing
+
+Resholve currently can't cope with the cyclical sourcing used by the pihole
+scripts, particularly between webpage.sh and basic-install.sh.
+
+Remove the reference to piholeCheckout.sh in the main script to reduce the
+amount of resholving needed.
+---
+ automated install/basic-install.sh | 2 --
+ 1 file changed, 2 deletions(-)
+
+diff --git a/automated install/basic-install.sh b/automated install/basic-install.sh
+index 24fe9e5..e71ab4f 100755
+--- a/automated install/basic-install.sh	
++++ b/automated install/basic-install.sh	
+@@ -1854,7 +1854,6 @@ finalExports() {
+     # Bring in the current settings and the functions to manipulate them
+     source "${setupVars}"
+     # shellcheck source=advanced/Scripts/webpage.sh
+-    source "${PI_HOLE_LOCAL_REPO}/advanced/Scripts/webpage.sh"
+ 
+     # Look for DNS server settings which would have to be reapplied
+     ProcessDNSSettings
+@@ -2674,7 +2673,6 @@ main() {
+             # generate a random password
+             pw=$(tr -dc _A-Z-a-z-0-9 < /dev/urandom | head -c 8)
+             # shellcheck disable=SC1091
+-            . /opt/pihole/webpage.sh
+             echo "WEBPASSWORD=$(HashPassword "${pw}")" >> "${setupVars}"
+         fi
+     fi
+-- 
+2.40.1
+
diff --git a/pkgs/by-name/pi/pihole/package.nix b/pkgs/by-name/pi/pihole/package.nix
new file mode 100644
index 000000000000..1d2450bd06e2
--- /dev/null
+++ b/pkgs/by-name/pi/pihole/package.nix
@@ -0,0 +1,260 @@
+{ stdenv
+, lib
+, fetchFromGitHub
+, makeWrapper
+, installShellFiles
+, bash
+, coreutils
+, curl
+, dig
+, gawk
+, getent
+, glibc
+, gnugrep
+, gnused
+, iproute2
+, killall
+, locale
+, netcat
+, nettools
+, pihole-ftl
+, procps
+, ncurses
+, util-linux
+, resholve
+, sqlite
+, libidn2
+, systemd
+, stateDir ? "/etc/pihole"
+}:
+
+(resholve.mkDerivation rec {
+  pname = "pihole";
+  version = "5.18.2";
+
+  src = fetchFromGitHub {
+    owner = "pi-hole";
+    repo = "pi-hole";
+    rev = "v${version}";
+    hash = "sha256-Z4X7i/Ht0rZt+WMkI+MbV+6wNy4UoudtdCo2QBXsZXY=";
+  };
+
+  patches = [
+    ./0001-NixOS-support.patch
+    ./0002-Patch-and-remove-unsupported-commands.patch
+    ./0003-Add-DONT_RESTART_FTL-option.patch
+    ./0004-Remove-cyclical-and-unnecessary-sourcing.patch
+  ];
+
+  nativeBuildInputs = [ makeWrapper installShellFiles ];
+
+  installPhase = ''
+    runHook preInstall
+
+    readonly scriptsDir=$out/usr/share/pihole
+    mkdir -p $scriptsDir
+
+    # The installation script is sourced by advanced/Scripts/webpage.sh
+    cp --parents -r -t $scriptsDir/ 'automated install/' advanced/{Scripts,Templates}/
+
+    mkdir -p $out/bin
+
+    cp -t $out/bin pihole
+
+    cp -t $scriptsDir/advanced/Scripts gravity.sh
+    chmod +x $scriptsDir/advanced/Scripts/gravity.sh
+
+    installShellCompletion --bash --name pihole.bash \
+      advanced/bash-completion/pihole
+
+    runHook postInstall
+  '';
+
+  solutions =
+    let
+      out = builtins.placeholder "out";
+      scriptsDir = "${out}/usr/share/pihole/advanced/Scripts";
+    in
+    rec {
+      default = {
+        scripts = [
+          "bin/pihole"
+          "usr/share/pihole/advanced/Scripts/gravity.sh"
+          "usr/share/pihole/advanced/Scripts/list.sh"
+          "usr/share/pihole/advanced/Scripts/pihole-reenable.sh"
+          "usr/share/pihole/advanced/Scripts/piholeARPTable.sh"
+          "usr/share/pihole/advanced/Scripts/piholeCheckout.sh"
+          "usr/share/pihole/advanced/Scripts/piholeDebug.sh"
+          "usr/share/pihole/advanced/Scripts/piholeLogFlush.sh"
+          "usr/share/pihole/advanced/Scripts/query.sh"
+          "usr/share/pihole/advanced/Scripts/update.sh"
+          "usr/share/pihole/advanced/Scripts/updatecheck.sh"
+          "usr/share/pihole/advanced/Scripts/utils.sh"
+          "usr/share/pihole/advanced/Scripts/version.sh"
+          "usr/share/pihole/advanced/Scripts/webpage.sh"
+          "usr/share/pihole/advanced/Scripts/database_migration/gravity-db.sh"
+        ];
+        interpreter = lib.getExe bash;
+        inputs = [
+          # TODO: see if these inputs can help resholving
+          "bin"
+          "usr/share/pihole/advanced/Scripts"
+
+          bash
+          coreutils
+          curl
+          dig
+          gawk
+          getent
+          gnugrep
+          gnused
+          iproute2
+          killall
+          libidn2
+          locale
+          ncurses
+          netcat
+          nettools
+          pihole-ftl
+          procps
+          sqlite
+          systemd
+          util-linux
+        ];
+        fake = {
+          source = [
+            "/etc/os-release"
+            "/etc/pihole/versions"
+            "/etc/pihole/setupVars.conf"
+          ];
+          external = [
+            # Used by chronometer.sh to get GPU information on Raspberry Pis
+            "sudo"
+            "vcgencmd"
+            # used by the checkout and update scripts, which are patched out
+            "git"
+            "getenforce"
+            "firewall-cmd"
+            "jq"
+            # Conditionally used in Docker builds
+            "service"
+            "lighttpd"
+            # Used in piholeLogFlush.sh
+            "/usr/sbin/logrotate"
+            # Used by teleporter in webpage.sh
+            "php"
+          ];
+        };
+        fix = {
+          "$PI_HOLE_BIN_DIR" = [ "${out}/bin" ];
+          "$PI_HOLE_FILES_DIR" = [ "${out}/usr/share/pihole" ];
+          "$PI_HOLE_INSTALL_DIR" = [ scriptsDir ];
+          "$PI_HOLE_LOCAL_REPO" = [ "${out}/usr/share/pihole" ];
+          "$PI_HOLE_SCRIPT_DIR" = [ scriptsDir ];
+          "$colfile" = [ "${scriptsDir}/COL_TABLE" ];
+          "$coltable" = [ "${scriptsDir}/COL_TABLE" ];
+          "$PIHOLE_COLTABLE_FILE" = [ "${scriptsDir}/COL_TABLE" ];
+          "$utilsfile" = [ "${scriptsDir}/utils.sh" ];
+          "$piholeGitDir" = [ "${out}/usr/share/pihole" ];
+          "$PIHOLE_COMMAND" = [ "pihole" ];
+        };
+        keep = {
+          source = [
+            "$pihole_FTL" # Global config file
+            "$setupVars" # Global config file
+            "$PIHOLE_SETUP_VARS_FILE"
+            "$versionsfile" # configuration file, doesn't exist on NixOS
+            "${out}/usr/share/pihole/automated install/basic-install.sh"
+            "${scriptsDir}/COL_TABLE"
+            "${scriptsDir}/database_migration/gravity-db.sh"
+            "${scriptsDir}/gravity.sh"
+            "${scriptsDir}/piholeCheckout.sh"
+            "${scriptsDir}/utils.sh"
+            "${scriptsDir}/webpage.sh"
+            "/etc/os-release"
+            "/etc/pihole/versions"
+            "/etc/pihole/setupVars.conf"
+            "$cachedVersions"
+          ];
+
+          "$PIHOLE_SETUP_VARS_FILE" = true;
+          "$PKG_INSTALL" = true; # System package manager, patched out
+          "$PKG_MANAGER" = true; # System package manager, patched out
+          "$cmd" = true; # ping or ping6
+          "$program_name" = true; # alias for $1
+          "$svc" = true; # dynamic restart command
+          "${out}/bin/pihole" = true;
+          "${scriptsDir}/chronometer.sh" = true;
+          "${scriptsDir}/gravity.sh" = true;
+          "${scriptsDir}/list.sh" = true;
+          "${scriptsDir}/pihole-reenable.sh" = true;
+          "${scriptsDir}/piholeARPTable.sh" = true;
+          "${scriptsDir}/piholeDebug.sh" = true;
+          "${scriptsDir}/piholeLogFlush.sh" = true;
+          "${scriptsDir}/query.sh" = true;
+          "${scriptsDir}/uninstall.sh" = true;
+          "${scriptsDir}/update.sh" = true;
+          "${scriptsDir}/updatecheck.sh" = true;
+          "${scriptsDir}/version.sh" = true;
+
+          # boolean variables
+          "$addmode" = true;
+          "$noReloadRequested" = true;
+          "$oldAvail" = true;
+          "$verbose" = true;
+          "$web" = true;
+          "$wildcard" = true;
+
+          # Note that this path needs to be quoted due to the whitespace.
+          # TODO: raise upstream resholve issue. pihole scripts specify this path
+          # both quoted and escaped. Resholve apparently requires matching the
+          # literal path, so we need to provide a version with and without the
+          # backslash.
+          "'${out}/usr/share/pihole/automated\\ install/basic-install.sh'" = true;
+          "'${out}/usr/share/pihole/automated install/basic-install.sh'" = true;
+
+          "/etc/.pihole" = true; # Patched with an override
+          "/etc/os-release" = true;
+          "/etc/pihole/versions" = true;
+          "/etc/pihole/setupVars.conf" = true;
+        };
+        execer = [
+          "cannot:${pihole-ftl}/bin/pihole-FTL"
+          "cannot:${iproute2}/bin/ip"
+          "cannot:${systemd}/bin/systemctl"
+          "cannot:${glibc.bin}/bin/ldd"
+          "cannot:${out}/bin/pihole"
+        ];
+      };
+      # The chronometer script defines a function called pihole-FTL. If this
+      # script is processed in the same solution as the others, resholve
+      # doesn't fix other uses of pihole-FTL which actually refer to the
+      # executable. Resholve appears to merge the scopes of all the scripts in
+      # the same solution, assuming every reference to pihole-FTL is the
+      # bash function.
+      chronometer = default // {
+        scripts = [ "usr/share/pihole/advanced/Scripts/chronometer.sh" ];
+      };
+    };
+
+  meta = {
+    description = "A black hole for Internet advertisements";
+    license = lib.licenses.eupl12;
+    maintainers = with lib.maintainers; [ williamvds ];
+    platforms = lib.platforms.linux;
+    mainProgram = "pihole";
+  };
+
+  passthru = {
+    stateDir = stateDir;
+  };
+}).overrideAttrs (old: {
+  # Resholve can't fix the hardcoded absolute paths, so substitute them before resholving
+  preFixup = ''
+    scriptsDir=$out/usr/share/pihole
+
+    substituteInPlace $out/bin/pihole $scriptsDir/advanced/Scripts/*.sh \
+      --replace-quiet /etc/.pihole $scriptsDir \
+      --replace-quiet /opt/pihole $scriptsDir/advanced/Scripts
+  '' + old.preFixup;
+})
