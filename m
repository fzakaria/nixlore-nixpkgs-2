From: "hqurve" <hqurve@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libreoffice: fix #152506 - add explicit dependencies on grep and coreutils to wrapper
Date: Fri, 31 Dec 2021 15:40:57 +0000
Message-ID: <152954.patch.1e12026447c3@nixpkgs.nixlore.dev>
In-Reply-To: <152954@nixpkgs.nixlore.dev>
References: <152954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152954/commits/1e12026447c3c3272ee19d8bb8fb8dcaf75c4e8a
X-GitHub-Login: hqurve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/libreoffice/wrapper.nix | 4 ++--
 pkgs/applications/office/libreoffice/wrapper.sh  | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/office/libreoffice/wrapper.nix b/pkgs/applications/office/libreoffice/wrapper.nix
index 08b01a4a051b..8287c51617f6 100644
--- a/pkgs/applications/office/libreoffice/wrapper.nix
+++ b/pkgs/applications/office/libreoffice/wrapper.nix
@@ -1,9 +1,9 @@
-{ libreoffice, runCommand, dbus, bash }:
+{ libreoffice, runCommand, coreutils, gnugrep, dbus, bash }:
 let
   jdk = libreoffice.jdk;
 in
 (runCommand libreoffice.name {
-  inherit dbus libreoffice jdk bash;
+  inherit coreutils dbus gnugrep libreoffice jdk bash;
 } ''
   mkdir -p "$out/bin"
   ln -s "${libreoffice}/share" "$out/share"
diff --git a/pkgs/applications/office/libreoffice/wrapper.sh b/pkgs/applications/office/libreoffice/wrapper.sh
index 9ab3a907a985..162bede3ec69 100644
--- a/pkgs/applications/office/libreoffice/wrapper.sh
+++ b/pkgs/applications/office/libreoffice/wrapper.sh
@@ -2,7 +2,7 @@
 export JAVA_HOME="${JAVA_HOME:-@jdk@}"
 #export SAL_USE_VCLPLUGIN="${SAL_USE_VCLPLUGIN:-gen}"
 
-if uname | grep Linux > /dev/null &&
+if "@coreutils@"/bin/uname | "@gnugrep@"/bin/grep Linux > /dev/null &&
        ! ( test -n "$DBUS_SESSION_BUS_ADDRESS" ); then
     dbus_tmp_dir="/run/user/$(id -u)/libreoffice-dbus"
     if ! test -d "$dbus_tmp_dir" && test -d "/run"; then
@@ -25,7 +25,7 @@ for PROFILE in $NIX_PROFILES; do
     fi
 done
 
-"@libreoffice@/bin/$(basename "$0")" "$@"
+"@libreoffice@/bin/$("@coreutils@"/bin/basename "$0")" "$@"
 code="$?"
 
 test -n "$dbus_socket_dir" && { rm -rf "$dbus_socket_dir"; kill $dbus_pid; }
