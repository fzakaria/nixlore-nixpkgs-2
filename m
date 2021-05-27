From: "misuzu" <bakalolka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos-install: ask which admin account to set password for
Date: Thu, 27 May 2021 16:02:23 +0000
Message-ID: <124602.patch.2c261befae5a@nixpkgs.nixlore.dev>
In-Reply-To: <124602@nixpkgs.nixlore.dev>
References: <124602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124602/commits/2c261befae5aa1dfe37156a60817f81e39141e58
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/man-nixos-install.xml        |  7 +-
 .../modules/installer/tools/nixos-install.sh  | 73 +++++++++++++++----
 2 files changed, 64 insertions(+), 16 deletions(-)

diff --git a/nixos/doc/manual/man-nixos-install.xml b/nixos/doc/manual/man-nixos-install.xml
index eb6680b65677..c1f382bcf033 100644
--- a/nixos/doc/manual/man-nixos-install.xml
+++ b/nixos/doc/manual/man-nixos-install.xml
@@ -70,6 +70,9 @@
 
    <arg>
     <group choice='req'>
+     <arg choice='plain'>
+      <option>--no-password</option>
+     </arg>
      <arg choice='plain'>
       <option>--no-root-password</option>
      </arg>
@@ -161,8 +164,8 @@
     </listitem>
     <listitem>
      <para>
-      It prompts you for a password for the root account (unless
-      <option>--no-root-password</option> is specified).
+      It prompts you for a password for an admin account (unless
+      <option>--no-password</option> is specified).
      </para>
     </listitem>
    </itemizedlist>
diff --git a/nixos/modules/installer/tools/nixos-install.sh b/nixos/modules/installer/tools/nixos-install.sh
index e7cf52f5e32b..4c0f7ec16bf7 100644
--- a/nixos/modules/installer/tools/nixos-install.sh
+++ b/nixos/modules/installer/tools/nixos-install.sh
@@ -59,8 +59,8 @@ while [ "$#" -gt 0 ]; do
         --no-channel-copy)
             noChannelCopy=1
             ;;
-        --no-root-password|--no-root-passwd)
-            noRootPasswd=1
+        --no-password|--no-root-password|--no-root-passwd)
+            noPasswd=1
             ;;
         --no-bootloader)
             noBootLoader=1
@@ -198,19 +198,64 @@ if [[ -z $noBootLoader ]]; then
     NIXOS_INSTALL_BOOTLOADER=1 nixos-enter --root "$mountPoint" -- /run/current-system/bin/switch-to-configuration boot
 fi
 
-# Ask the user to set a root password, but only if the passwd command
-# exists (i.e. when mutable user accounts are enabled).
-if [[ -z $noRootPasswd ]] && [ -t 0 ]; then
+# Do not ask to set password if `--no-password` is passed or stdin is unavailable
+if [[ -z $noPasswd ]] && [ -t 0 ]; then
+    # Ask the user to set passwords, but only if the passwd command
+    # exists (i.e. when mutable user accounts are enabled).
     if nixos-enter --root "$mountPoint" -c 'test -e /nix/var/nix/profiles/system/sw/bin/passwd'; then
-        set +e
-        nixos-enter --root "$mountPoint" -c 'echo "setting root password..." && /nix/var/nix/profiles/system/sw/bin/passwd'
-        exit_code=$?
-        set -e
-
-        if [[ $exit_code != 0 ]]; then
-            echo "Setting a root password failed with the above printed error."
-            echo "You can set the root password manually by executing \`nixos-enter --root ${mountPoint@Q}\` and then running \`passwd\` in the shell of the new system."
-            exit $exit_code
+        usersFile="$mountPoint/nix/var/nix/profiles/system/sw/share/nixos/users-groups.json"
+
+        # nixos-install is not guaranteed to be run against
+        # the same version of nixpkgs it comes from. If
+        # the users-groups.json doesn't exist but passwd
+        # exists, we have to assume they need a root password
+        # even though they may have mutableUsers = false.
+        if [[ -e "$usersFile" ]]; then
+            admins=$(jq -Mr '
+                .admins |
+                .[] | .name' "$usersFile")
+            if jq -e '.mutableUsers == false' "$usersFile" > /dev/null; then
+                adminsWithPassword="root"
+            else
+                adminsWithPassword=$(jq -Mr '
+                    .admins |
+                    map(select(.hasPassword == true)) |
+                    .[] | .name' "$usersFile")
+            fi
+        else
+            admins="root"
+            adminsWithPassword=""
+        fi
+
+        if [[ -z "$adminsWithPassword" ]]; then
+            echo
+            echo "Please supply the username of an admin user and a new password."
+            echo "Supplying no username will cause no password to be set."
+            echo
+            echo "Valid admin users are:" $admins
+
+            while read -p "Username: " user; do
+                if [[ $user == "" ]]; then
+                    echo "Not setting any passwords!"
+                    echo "You can execute \`nixos-install\` again if this is not what you intended."
+                    echo
+                    break
+                elif echo "$admins" | grep -F -q -w "$user"; then
+                    set +e
+                    nixos-enter --root "$mountPoint" -c "echo \"setting $user password...\" && /nix/var/nix/profiles/system/sw/bin/passwd $user"
+                    exit_code=$?
+                    set -e
+
+                    if [[ $exit_code != 0 ]]; then
+                        echo "Setting the $user password failed with the above printed error."
+                        echo "You can set the $user password manually by executing \`nixos-enter --root ${mountPoint@Q} -c 'passwd $user'\`."
+                        exit $exit_code
+                    fi
+                    break
+                else
+                    echo "Valid users are:" $admins
+                fi
+            done
         fi
     fi
 fi
