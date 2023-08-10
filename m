From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nextcloud: Add ensureUsers option
Date: Thu, 10 Aug 2023 11:29:06 +0000
Message-ID: <248334.patch.73032d413860@nixpkgs.nixlore.dev>
In-Reply-To: <248334@nixpkgs.nixlore.dev>
References: <248334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248334/commits/73032d413860bb5a4fa126ea2d49159cfab1dcb9
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2311.section.md   |  2 +
 nixos/modules/services/web-apps/nextcloud.nix | 52 +++++++++++++++++++
 2 files changed, 54 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
index 05ef05567543..2b70cfcf3eef 100644
--- a/nixos/doc/manual/release-notes/rl-2311.section.md
+++ b/nixos/doc/manual/release-notes/rl-2311.section.md
@@ -144,6 +144,8 @@
   - If [`system.stateVersion`](#opt-system.stateVersion) is >=23.05, `pkgs.nextcloud26` will be installed by default.
   - Please note that an upgrade from v25 (or older) to v27 directly is not possible. Please upgrade to `nextcloud26` (or earlier) first. Nextcloud prohibits skipping major versions while upgrading. You can upgrade by declaring [`services.nextcloud.package = pkgs.nextcloud26;`](options.html#opt-services.nextcloud.package).
 
+- The Nextcloud module now provides the option to add and configure users decleratively using [`services.nextcloud.ensureUsers`](options.html#opt-services.nextcloud.ensureUsers).
+
 - New options were added to `services.searx` for better SearXNG support, including options for the built-in rate limiter and bot protection and automatically configuring a local redis server.
 
 - A new option was added to the virtualisation module that enables specifying explicitly named network interfaces in QEMU VMs. The existing `virtualisation.vlans` is still supported for cases where the name of the network interface is irrelevant.
diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
index 078164866dd6..1d4ebd6b8940 100644
--- a/nixos/modules/services/web-apps/nextcloud.nix
+++ b/nixos/modules/services/web-apps/nextcloud.nix
@@ -702,6 +702,43 @@ in {
         '';
       };
     };
+
+    ensureUsers = mkOption {
+      default = {};
+      description = lib.mdDoc ''
+        List of user accounts which get automatically created if they don't
+        exist yet. This option does not delete accounts which are not listed
+        anymore.
+      '';
+      example = {
+        user1 = {
+          passwordFile = /secrets/user1-localhost;
+          email = "user1@localhost";
+        };
+        user2 = {
+          passwordFile = /secrets/user2-localhost;
+          email = "user2@localhost";
+        };
+      };
+      type = types.attrsOf (types.submodule {
+        options = {
+          passwordFile = mkOption {
+            type = types.path;
+            example = "/path/to/file";
+            default = null;
+            description = lib.mdDoc ''
+              Specifies the path to a file containing the
+              clear text password for the user.
+            '';
+          };
+          email = mkOption {
+            type = types.str;
+            example = "user1@localhost";
+            default = null;
+          };
+        };
+      });
+    };
   };
 
   config = mkIf cfg.enable (mkMerge [
@@ -1018,6 +1055,21 @@ in {
             ''}
 
             ${occSetTrustedDomainsCmd}
+
+            ${optionalString (cfg.ensureUsers != {}) ''
+              ${concatStringsSep "\n" (mapAttrsToList (name: cfg: ''
+                if ${occ}/bin/nextcloud-occ user:info "${name}" | grep "user not found"; then
+                  export OC_PASS="$(cat ${escapeShellArg cfg.passwordFile})"
+                  ${occ}/bin/nextcloud-occ user:add --password-from-env "${name}"
+                fi
+                if ! ${occ}/bin/nextcloud-occ user:info "${name}" | grep "user not found"; then
+                  ${optionalString (cfg.email != null) ''
+                    ${occ}/bin/nextcloud-occ user:setting "${name}" settings email "${cfg.email}"
+                  ''}
+                fi
+              '') cfg.ensureUsers)}
+            ''}
+
           '';
           serviceConfig.Type = "oneshot";
           serviceConfig.User = "nextcloud";
