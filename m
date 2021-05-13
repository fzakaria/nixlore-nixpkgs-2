From: "Pamplemousse" <xav.maso@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] nixos/services/freenet: Rename option for constistency
Date: Thu, 13 May 2021 15:50:21 +0000
Message-ID: <122847.patch.2fb0c5b064d3@nixpkgs.nixlore.dev>
In-Reply-To: <122847@nixpkgs.nixlore.dev>
References: <122847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122847/commits/2fb0c5b064d316558adaf91ea1b1818de4da625d
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Pamplemousse <xav.maso@gmail.com>
---
 nixos/doc/manual/from_md/release-notes/rl-2111.section.xml | 7 +++++++
 nixos/doc/manual/release-notes/rl-2111.section.md          | 2 ++
 nixos/modules/services/networking/freenet.nix              | 7 +++++--
 3 files changed, 14 insertions(+), 2 deletions(-)

diff --git a/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml
index de2cd7bef6d6..bfa58c22ffb7 100644
--- a/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml
+++ b/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml
@@ -756,6 +756,13 @@
           this up.
         </para>
       </listitem>
+      <listitem>
+        <para>
+          The option <literal>services.freenet.nice</literal> has been
+          renamed to
+          <link xlink:href="options.html#opt-services.freenet.daemonNiceLevel">services.freenet.daemonNiceLevel</link>.
+        </para>
+      </listitem>
     </itemizedlist>
   </section>
 </section>
diff --git a/nixos/doc/manual/release-notes/rl-2111.section.md b/nixos/doc/manual/release-notes/rl-2111.section.md
index 1ce78a4d7745..f73a88c082b7 100644
--- a/nixos/doc/manual/release-notes/rl-2111.section.md
+++ b/nixos/doc/manual/release-notes/rl-2111.section.md
@@ -194,3 +194,5 @@ pt-services.clipcat.enable).
 - The [networking.wireless.iwd](options.html#opt-networking.wireless.iwd.enable) module has a new [networking.wireless.iwd.settings](options.html#opt-networking.wireless.iwd.settings) option.
 
 - The [services.syncoid.enable](options.html#opt-services.syncoid.enable) module now properly drops ZFS permissions after usage. Before it delegated permissions to whole pools instead of datasets and didn't clean up after execution. You can manually look this up for your pools by running `zfs allow your-pool-name` and use `zfs unallow syncoid your-pool-name` to clean this up.
+
+- The option `services.freenet.nice` has been renamed to [services.freenet.daemonNiceLevel](options.html#opt-services.freenet.daemonNiceLevel).
diff --git a/nixos/modules/services/networking/freenet.nix b/nixos/modules/services/networking/freenet.nix
index 3da3ab0c7df4..cc845efacb11 100644
--- a/nixos/modules/services/networking/freenet.nix
+++ b/nixos/modules/services/networking/freenet.nix
@@ -12,6 +12,9 @@ let
 in
 
 {
+  imports = [
+    (mkRenamedOptionModule [ "services" "freenet" "nice" ] [ "services" "freenet" "daemonNiceLevel" ])
+  ];
 
   ### configuration
 
@@ -25,7 +28,7 @@ in
         description = "Enable the Freenet daemon";
       };
 
-      nice = mkOption {
+      daemonNiceLevel = mkOption {
         type = types.int;
         default = 10;
         description = "Set the nice level for the Freenet daemon";
@@ -47,7 +50,7 @@ in
       serviceConfig.User = "freenet";
       serviceConfig.UMask = "0007";
       serviceConfig.WorkingDirectory = varDir;
-      serviceConfig.Nice = cfg.nice;
+      serviceConfig.Nice = cfg.daemonNiceLevel;
     };
 
     users.users.freenet = {
