From: "Netali" <me@netali.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/pam_mount: fixed option examples
Date: Mon, 07 Jun 2021 13:46:56 +0000
Message-ID: <126069.patch.57b04ed7edbe@nixpkgs.nixlore.dev>
In-Reply-To: <126069@nixpkgs.nixlore.dev>
References: <126069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126069/commits/57b04ed7edbee8d910adf26b76010974dd3589c3
X-GitHub-Login: NetaliDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/pam_mount.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/security/pam_mount.nix b/nixos/modules/security/pam_mount.nix
index de42d5052839..e25ace38f57f 100644
--- a/nixos/modules/security/pam_mount.nix
+++ b/nixos/modules/security/pam_mount.nix
@@ -33,7 +33,7 @@ in
       additionalSearchPaths = mkOption {
         type = types.listOf types.package;
         default = [];
-        example = "[ pkgs.bindfs ]";
+        example = literalExample "[ pkgs.bindfs ]";
         description = ''
           Additional programs to include in the search path of pam_mount.
           Useful for example if you want to use some FUSE filesystems like bindfs.
@@ -43,7 +43,9 @@ in
       fuseMountOptions = mkOption {
         type = types.listOf types.str;
         default = [];
-        example = [ "nodev" "nosuid" "force-user=%(USER)" "gid=%(USERGID)" "perms=0700" "chmod-deny" "chown-deny" "chgrp-deny" ];
+        example = literalExample ''
+          [ "nodev" "nosuid" "force-user=%(USER)" "gid=%(USERGID)" "perms=0700" "chmod-deny" "chown-deny" "chgrp-deny" ]
+        '';
         description = ''
           Global mount options that apply to every FUSE volume.
           You can define volume-specific options in the volume definitions.
