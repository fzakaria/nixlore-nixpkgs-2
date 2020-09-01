From: "mohe2015" <Moritz.Hedtke@t-online.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] nixos/wordpress: Use separate database for each wordpress instance
Date: Tue, 01 Sep 2020 14:50:59 +0000
Message-ID: <96910.patch.28afe07a9294@nixpkgs.nixlore.dev>
In-Reply-To: <96910@nixpkgs.nixlore.dev>
References: <96910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96910/commits/28afe07a9294c314b489dd742a9eb3680d95c96c
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../from_md/release-notes/rl-2111.section.xml       | 13 +++++++++++++
 nixos/doc/manual/release-notes/rl-2111.section.md   |  3 +++
 nixos/modules/services/web-apps/wordpress.nix       |  4 ++--
 3 files changed, 18 insertions(+), 2 deletions(-)

diff --git a/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml
index 20c64f2a6710..1517718f95b7 100644
--- a/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml
+++ b/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml
@@ -727,6 +727,19 @@
           <literal>linuxPackages_5_10_hardened</literal>.
         </para>
       </listitem>
+      <listitem>
+        <para>
+          <literal>services.wordpress.$name.database.name</literal>
+          default value has changed from <literal>wordpress</literal> to
+          <literal>wordpress-${name}</literal> on NixOS installations
+          where <literal>system.stateVersion</literal> is
+          <literal>21.11</literal> or higher. This will break existing
+          installations if you don’t manually set
+          <literal>services.wordpress.$name.database.name</literal> back
+          to <literal>wordpress</literal> or rename the database
+          manually to the new name.
+        </para>
+      </listitem>
     </itemizedlist>
   </section>
   <section xml:id="sec-release-21.11-notable-changes">
diff --git a/nixos/doc/manual/release-notes/rl-2111.section.md b/nixos/doc/manual/release-notes/rl-2111.section.md
index 87747e0fc1ba..040516019153 100644
--- a/nixos/doc/manual/release-notes/rl-2111.section.md
+++ b/nixos/doc/manual/release-notes/rl-2111.section.md
@@ -188,6 +188,9 @@ To be able to access the web UI this port needs to be opened in the firewall.
   a hardened kernel, please pin it explicitly with a versioned attribute such as
   `linuxPackages_5_10_hardened`.
 
+- `services.wordpress.$name.database.name` default value has changed from `wordpress` to `wordpress-${name}` on NixOS installations where `system.stateVersion` is `21.11` or higher.
+  This will break existing installations if you don't manually set `services.wordpress.$name.database.name` back to `wordpress` or rename the database manually to the new name.
+
 ## Other Notable Changes {#sec-release-21.11-notable-changes}
 
 - The setting [`services.openssh.logLevel`](options.html#opt-services.openssh.logLevel) `"VERBOSE"` `"INFO"`. This brings NixOS in line with upstream and other Linux distributions, and reduces log spam on servers due to bruteforcing botnets.
diff --git a/nixos/modules/services/web-apps/wordpress.nix b/nixos/modules/services/web-apps/wordpress.nix
index b7691b5fef16..a69f8ce6da66 100644
--- a/nixos/modules/services/web-apps/wordpress.nix
+++ b/nixos/modules/services/web-apps/wordpress.nix
@@ -169,7 +169,7 @@ let
 
           name = mkOption {
             type = types.str;
-            default = "wordpress";
+            default = if lib.versionAtLeast config.system.stateVersion "21.11" then "wordpress-${name}" else "wordpress";
             description = "Database name.";
           };
 
@@ -315,7 +315,7 @@ in
       ensureDatabases = mapAttrsToList (hostName: cfg: cfg.database.name) eachSite;
       ensureUsers = mapAttrsToList (hostName: cfg:
         { name = cfg.database.user;
-          ensurePermissions = { "${cfg.database.name}.*" = "ALL PRIVILEGES"; };
+          ensurePermissions = { "`${cfg.database.name}`.*" = "ALL PRIVILEGES"; };
         }
       ) eachSite;
     };
