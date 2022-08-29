From: "Moritz Hedtke" <Moritz.Hedtke@t-online.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] nixos/wordpress: Fix loosing theme and plugin settings on update.
Date: Mon, 29 Aug 2022 21:32:17 +0000
Message-ID: <188863.patch.a45772c7371c@nixpkgs.nixlore.dev>
In-Reply-To: <188863@nixpkgs.nixlore.dev>
References: <188863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188863/commits/a45772c7371cfa6c307c36a5f5d98f7aa49005ea
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../from_md/release-notes/rl-2211.section.xml | 28 +++++++++++++++++++
 .../manual/release-notes/rl-2211.section.md   | 15 ++++++++++
 nixos/modules/services/web-apps/wordpress.nix |  4 +--
 3 files changed, 45 insertions(+), 2 deletions(-)

diff --git a/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml
index a951835a0764..11b326367e0f 100644
--- a/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml
+++ b/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml
@@ -422,6 +422,34 @@
           instead.
         </para>
       </listitem>
+      <listitem>
+        <para>
+          The WordPress module now stores themes and plugins in a
+          directory name without appending the current version. This
+          avoids loosing settings when upgrading themes and plugins as
+          some of them use the directory name to store the settings in
+          the database. This needs manual intervention in case of using
+          such a broken plugin or theme which is rare.
+        </para>
+        <programlisting language="bash">
+nix-shell -p wp-cli
+cat /etc/httpd/httpd.conf  | grep &quot;\-wordpress-&quot;
+cd /nix/store/xxx-wordpress-xxx/share/wordpress
+sudo -u wordpress wp maintenance-mode activate
+sudo -u wordpress wp maintenance-mode status
+sudo -u wordpress wp db export
+sudo -u wordpress wp db search name-version
+sudo -u wordpress wp search-replace --dry-run --verbose --precise name-version name
+# repeat without --dry-run if satisfied with results
+sudo -u wordpress wp maintenance-mode deactivate
+</programlisting>
+        <para>
+          (https://developer.wordpress.org/cli/commands/). Afterwards
+          verify that the website is working fine and no settings got
+          lost. If case of loss you can recover using the exported sql
+          dump.
+        </para>
+      </listitem>
       <listitem>
         <para>
           <literal>k3s</literal> no longer supports docker as runtime
diff --git a/nixos/doc/manual/release-notes/rl-2211.section.md b/nixos/doc/manual/release-notes/rl-2211.section.md
index 73348007cb73..b8eb911d5ed9 100644
--- a/nixos/doc/manual/release-notes/rl-2211.section.md
+++ b/nixos/doc/manual/release-notes/rl-2211.section.md
@@ -148,6 +148,21 @@ Available as [services.patroni](options.html#opt-services.patroni.enable).
 - (Neo)Vim can not be configured with `configure.pathogen` anymore to reduce maintainance burden.
 Use `configure.packages` instead.
 
+- The WordPress module now stores themes and plugins in a directory name without appending the current version. This avoids loosing settings when upgrading themes and plugins as some of them use the directory name to store the settings in the database. This needs manual intervention in case of using such a broken plugin or theme which is rare.
+  ```bash
+  nix-shell -p wp-cli
+  cat /etc/httpd/httpd.conf  | grep "\-wordpress-"
+  cd /nix/store/xxx-wordpress-xxx/share/wordpress
+  sudo -u wordpress wp maintenance-mode activate
+  sudo -u wordpress wp maintenance-mode status
+  sudo -u wordpress wp db export
+  sudo -u wordpress wp db search name-version
+  sudo -u wordpress wp search-replace --dry-run --verbose --precise name-version name
+  # repeat without --dry-run if satisfied with results
+  sudo -u wordpress wp maintenance-mode deactivate
+  ```
+  (https://developer.wordpress.org/cli/commands/). Afterwards verify that the website is working fine and no settings got lost. If case of loss you can recover using the exported sql dump.
+
 - `k3s` no longer supports docker as runtime due to upstream dropping support.
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/nixos/modules/services/web-apps/wordpress.nix b/nixos/modules/services/web-apps/wordpress.nix
index 3191f4a00be7..dad83448e2f5 100644
--- a/nixos/modules/services/web-apps/wordpress.nix
+++ b/nixos/modules/services/web-apps/wordpress.nix
@@ -31,8 +31,8 @@ let
       # Since hard linking directories is not allowed, copying is the next best thing.
 
       # copy additional plugin(s) and theme(s)
-      ${concatMapStringsSep "\n" (theme: "cp -r ${theme} $out/share/wordpress/wp-content/themes/${theme.name}") cfg.themes}
-      ${concatMapStringsSep "\n" (plugin: "cp -r ${plugin} $out/share/wordpress/wp-content/plugins/${plugin.name}") cfg.plugins}
+      ${concatMapStringsSep "\n" (theme: "cp -r ${theme} $out/share/wordpress/wp-content/themes/${theme.passthru.wpName or theme.pname}") cfg.themes}
+      ${concatMapStringsSep "\n" (plugin: "cp -r ${plugin} $out/share/wordpress/wp-content/plugins/${plugin.passthru.wpName or plugin.pname}") cfg.plugins}
     '';
   };
 
