From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-install: don't prompt for passwords when mutableUsers = false
Date: Fri, 20 Nov 2020 02:57:49 +0000
Message-ID: <104343.patch.0b36e652a9be@nixpkgs.nixlore.dev>
In-Reply-To: <104343@nixpkgs.nixlore.dev>
References: <104343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104343/commits/0b36e652a9beac24c6f40326ac873d58be760d69
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes a regression reported in #95778, caused by #16703.
---
 nixos/modules/config/users-groups.nix         |  2 ++
 .../modules/installer/tools/nixos-install.sh  | 25 ++++++++++++++++++-
 nixos/modules/system/activation/top-level.nix |  1 +
 3 files changed, 27 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
index 72285fe631da..637830624ace 100644
--- a/nixos/modules/config/users-groups.nix
+++ b/nixos/modules/config/users-groups.nix
@@ -567,6 +567,8 @@ in {
     # for backwards compatibility
     system.activationScripts.groups = stringAfter [ "users" ] "";
 
+    system.build.users-groups-spec = spec;
+
     # Install all the user shells
     environment.systemPackages = systemShells;
 
diff --git a/nixos/modules/installer/tools/nixos-install.sh b/nixos/modules/installer/tools/nixos-install.sh
index 9d49d4055e43..73919182b900 100644
--- a/nixos/modules/installer/tools/nixos-install.sh
+++ b/nixos/modules/installer/tools/nixos-install.sh
@@ -200,7 +200,30 @@ fi
 # Ask the user to set a root password, but only if the passwd command
 # exists (i.e. when mutable user accounts are enabled).
 if [[ -z $noRootPasswd ]] && [ -t 0 ]; then
-    if nixos-enter --root "$mountPoint" -c 'test -e /nix/var/nix/profiles/system/sw/bin/passwd'; then
+    should_set_password() (
+        if [[ ! -L "$system/sw/bin/passwd" ]]; then
+            # 16.03-era nixpkgs didn't have passwd if users were
+            # not mutable. The check seems valid still, in case
+            # we stop providing passwd.
+            return 1
+        fi
+
+        # nixos-install is not guaranteed to be run against
+        # the same version of nixpkgs it comes from. If
+        # the users-groups.json doesn't exist but passwd
+        # exists, we have to assume they need a root password
+        # even though they may have mutableUsers = false.
+        if [[ -e "$system/users-groups.json" ]] \
+                && jq -e '.mutableUsers == false' \
+                   "$system/users-groups.json" > /dev/null; then
+            return 1
+        fi
+
+        # we can't prove we shoudn't, so I suppose we should.
+        return 0
+    )
+
+    if should_set_password; then
         set +e
         nixos-enter --root "$mountPoint" -c 'echo "setting root password..." && /nix/var/nix/profiles/system/sw/bin/passwd'
         exit_code=$?
diff --git a/nixos/modules/system/activation/top-level.nix b/nixos/modules/system/activation/top-level.nix
index 2724d9f9cb6f..063e9862164b 100644
--- a/nixos/modules/system/activation/top-level.nix
+++ b/nixos/modules/system/activation/top-level.nix
@@ -63,6 +63,7 @@ let
       cp ${config.system.build.bootStage2} $out/init
       substituteInPlace $out/init --subst-var-by systemConfig $out
 
+      ln -s ${config.system.build.users-groups-spec} $out/users-groups.json
       ln -s ${config.system.build.etc}/etc $out/etc
       ln -s ${config.system.path} $out/sw
       ln -s "$systemd" $out/systemd
