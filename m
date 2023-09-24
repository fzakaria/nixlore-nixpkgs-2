From: "Janik H." <janik@aq0.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/users-groups: add recursiveCreateHome
Date: Sun, 24 Sep 2023 00:30:35 +0000
Message-ID: <256989.patch.c94fe025912a@nixpkgs.nixlore.dev>
In-Reply-To: <256989@nixpkgs.nixlore.dev>
References: <256989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256989/commits/c94fe025912a885024d5e170cb9f6f6ed2ce5d8d
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/update-users-groups.pl |  5 ++++-
 nixos/modules/config/users-groups.nix       | 10 +++++++++-
 nixos/tests/user-home-mode.nix              |  7 +++++++
 3 files changed, 20 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/config/update-users-groups.pl b/nixos/modules/config/update-users-groups.pl
index 7c6851473f42..710faddd9e6e 100644
--- a/nixos/modules/config/update-users-groups.pl
+++ b/nixos/modules/config/update-users-groups.pl
@@ -235,7 +235,10 @@ foreach my $u (@{$spec->{users}}) {
     # Ensure home directory incl. ownership and permissions.
     if ($u->{createHome} and !$is_dry) {
         make_path($u->{home}, { mode => oct($u->{homeMode}) }) if ! -e $u->{home};
-        chown $u->{uid}, $u->{gid}, $u->{home};
+        system("chown",
+                ($u->{recursiveCreateHome} ? "-R" : ()),
+                "$u->{uid}:$u->{gid}",
+                 $u->{home}) == 0 || warn "warning: unable to chown $u->{home}, $!";
         chmod oct($u->{homeMode}), $u->{home};
     }
 
diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
index 5158974c27b3..a952f76f9356 100644
--- a/nixos/modules/config/users-groups.nix
+++ b/nixos/modules/config/users-groups.nix
@@ -219,6 +219,14 @@ let
         '';
       };
 
+      recursiveCreateHome = mkOption {
+        type = types.bool;
+        default = false;
+        description = lib.mdDoc ''
+          Whether to recursivley ensure ownership of the users home direcotry
+        '';
+      };
+
       useDefaultShell = mkOption {
         type = types.bool;
         default = false;
@@ -454,7 +462,7 @@ let
     inherit (cfg) mutableUsers;
     users = mapAttrsToList (_: u:
       { inherit (u)
-          name uid group description home homeMode createHome isSystemUser
+          name uid group description home homeMode createHome recursiveCreateHome isSystemUser
           password hashedPasswordFile hashedPassword
           autoSubUidGidRange subUidRanges subGidRanges
           initialPassword initialHashedPassword expires;
diff --git a/nixos/tests/user-home-mode.nix b/nixos/tests/user-home-mode.nix
index 070cb0b75cc9..b9b77d5307ae 100644
--- a/nixos/tests/user-home-mode.nix
+++ b/nixos/tests/user-home-mode.nix
@@ -10,8 +10,13 @@ import ./make-test-python.nix ({ lib, ... }: {
     users.users.bob = {
       initialPassword = "pass2";
       isNormalUser = true;
+      recursiveCreateHome = true;
       homeMode = "750";
     };
+    boot.initrd.postMountCommands = ''
+      mkdir -p $targetRoot/home/bob/.config
+      touch $targetRoot/home/bob/.config/user-dirs.dirs
+    '';
   };
 
   testScript = ''
@@ -23,5 +28,7 @@ import ./make-test-python.nix ({ lib, ... }: {
     machine.send_chars("pass1\n")
     machine.succeed('[ "$(stat -c %a /home/alice)" == "700" ]')
     machine.succeed('[ "$(stat -c %a /home/bob)" == "750" ]')
+    machine.succeed('[ "$(stat -c %U:%G /home/bob/.config)" == "bob:users" ]')
+    machine.succeed('[ "$(stat -c %U:%G /home/bob/.config/user-dirs.dirs)" = "bob:users" ]')
   '';
 })
