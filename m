From: "misuzu" <bakalolka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixos/users: expose `$system/sw/share/nixos/users-groups.json` for `nixos-install`
Date: Thu, 27 May 2021 16:02:22 +0000
Message-ID: <124602.patch.76d987904029@nixpkgs.nixlore.dev>
In-Reply-To: <124602@nixpkgs.nixlore.dev>
References: <124602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124602/commits/76d9879040293800e201f44faab0f6f3b6a13b72
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/users-groups.nix | 61 +++++++++++++++++++++------
 1 file changed, 47 insertions(+), 14 deletions(-)

diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
index d3bdf218c339..33ea4534897f 100644
--- a/nixos/modules/config/users-groups.nix
+++ b/nixos/modules/config/users-groups.nix
@@ -433,18 +433,46 @@ let
   uidsAreUnique = idsAreUnique (filterAttrs (n: u: u.uid != null) cfg.users) "uid";
   gidsAreUnique = idsAreUnique (filterAttrs (n: g: g.gid != null) cfg.groups) "gid";
 
-  spec = pkgs.writeText "users-groups.json" (builtins.toJSON {
-    inherit (cfg) mutableUsers;
-    users = mapAttrsToList (_: u:
-      { inherit (u)
-          name uid group description home homeMode createHome isSystemUser
-          password passwordFile hashedPassword
-          autoSubUidGidRange subUidRanges subGidRanges
-          initialPassword initialHashedPassword;
-        shell = utils.toShellPath u.shell;
-      }) cfg.users;
-    groups = attrValues cfg.groups;
-  });
+  specPackage = pkgs.stdenv.mkDerivation {
+    name = "users-groups";
+    phases = [ "installPhase" ];
+    installPhase = let
+    admins = filterAttrs
+      (n: u: u.name == "root" || (
+        u.isNormalUser &&
+        config.security.sudo.enable &&
+        (elem u.name cfg.groups.wheel.members)))
+      cfg.users;
+    in ''
+      mkdir -p $out/share/nixos
+      cat <<EOF > $out/share/nixos/users-groups.json
+        ${(builtins.toJSON {
+          inherit (cfg) mutableUsers;
+          admins = mapAttrsToList (_: u: {
+            inherit (u) name;
+            hasPassword = any
+              (p: p != null)
+              (with u; [
+                password
+                passwordFile
+                hashedPassword
+                initialPassword
+                initialHashedPassword
+              ]);
+          }) admins;
+          users = mapAttrsToList (_: u:
+            { inherit (u)
+                name uid group description home homeMode createHome isSystemUser
+                password passwordFile hashedPassword
+                autoSubUidGidRange subUidRanges subGidRanges
+                initialPassword initialHashedPassword;
+              shell = utils.toShellPath u.shell;
+            }) cfg.users;
+          groups = attrValues cfg.groups;
+        })}
+      EOF
+    '';
+  };
 
   systemShells =
     let
@@ -595,7 +623,7 @@ in {
         install -m 0755 -d /home
 
         ${pkgs.perl.withPackages (p: [ p.FileSlurp p.JSON ])}/bin/perl \
-        -w ${./update-users-groups.pl} ${spec}
+        -w ${./update-users-groups.pl} ${specPackage}/share/nixos/users-groups.json
       '';
     };
 
@@ -603,7 +631,12 @@ in {
     system.activationScripts.groups = stringAfter [ "users" ] "";
 
     # Install all the user shells
-    environment.systemPackages = systemShells;
+    environment.systemPackages = systemShells ++ [
+      # Used in nixos-install
+      specPackage
+    ];
+    # Expose users-groups.json to nixos-install
+    environment.pathsToLink = [ "/share/nixos" ];
 
     environment.etc = (mapAttrs' (_: { packages, name, ... }: {
       name = "profiles/per-user/${name}";
