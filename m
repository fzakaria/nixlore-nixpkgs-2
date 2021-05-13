From: "Pamplemousse" <xav.maso@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] nixos/services/icecream: Rename option for constistency
Date: Thu, 13 May 2021 15:50:22 +0000
Message-ID: <122847.patch.15532b1a3210@nixpkgs.nixlore.dev>
In-Reply-To: <122847@nixpkgs.nixlore.dev>
References: <122847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122847/commits/15532b1a32104b580e2326f1ca3f454dafd41505
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Pamplemousse <xav.maso@gmail.com>
---
 nixos/doc/manual/from_md/release-notes/rl-2111.section.xml | 7 +++++++
 nixos/doc/manual/release-notes/rl-2111.section.md          | 2 ++
 nixos/modules/services/networking/icecream/daemon.nix      | 7 +++++--
 3 files changed, 14 insertions(+), 2 deletions(-)

diff --git a/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml
index bfa58c22ffb7..0313f1d34519 100644
--- a/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml
+++ b/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml
@@ -763,6 +763,13 @@
           <link xlink:href="options.html#opt-services.freenet.daemonNiceLevel">services.freenet.daemonNiceLevel</link>.
         </para>
       </listitem>
+      <listitem>
+        <para>
+          The option <literal>services.icecream.nice</literal> has been
+          renamed to
+          <link xlink:href="options.html#opt-services.icecream.daemonNiceLevel">services.icecream.daemonNiceLevel</link>.
+        </para>
+      </listitem>
     </itemizedlist>
   </section>
 </section>
diff --git a/nixos/doc/manual/release-notes/rl-2111.section.md b/nixos/doc/manual/release-notes/rl-2111.section.md
index f73a88c082b7..03b3c02d7943 100644
--- a/nixos/doc/manual/release-notes/rl-2111.section.md
+++ b/nixos/doc/manual/release-notes/rl-2111.section.md
@@ -196,3 +196,5 @@ pt-services.clipcat.enable).
 - The [services.syncoid.enable](options.html#opt-services.syncoid.enable) module now properly drops ZFS permissions after usage. Before it delegated permissions to whole pools instead of datasets and didn't clean up after execution. You can manually look this up for your pools by running `zfs allow your-pool-name` and use `zfs unallow syncoid your-pool-name` to clean this up.
 
 - The option `services.freenet.nice` has been renamed to [services.freenet.daemonNiceLevel](options.html#opt-services.freenet.daemonNiceLevel).
+
+- The option `services.icecream.nice` has been renamed to [services.icecream.daemonNiceLevel](options.html#opt-services.icecream.daemonNiceLevel).
diff --git a/nixos/modules/services/networking/icecream/daemon.nix b/nixos/modules/services/networking/icecream/daemon.nix
index 2975696f9c24..f948d6b9ca2d 100644
--- a/nixos/modules/services/networking/icecream/daemon.nix
+++ b/nixos/modules/services/networking/icecream/daemon.nix
@@ -5,6 +5,9 @@ with lib;
 let
   cfg = config.services.icecream.daemon;
 in {
+  imports = [
+    (mkRenamedOptionModule [ "services" "icecream" "daemon" "nice" ] [ "services" "icecream" "daemon" "daemonNiceLevel" ])
+  ];
 
   ###### interface
 
@@ -72,7 +75,7 @@ in {
         '';
       };
 
-      nice = mkOption {
+      daemonNiceLevel = mkOption {
         type = types.int;
         default = 5;
         description = ''
@@ -131,7 +134,7 @@ in {
           "${getBin cfg.package}/bin/iceccd"
           "-b" "$STATE_DIRECTORY"
           "-u" "icecc"
-          (toString cfg.nice)
+          (toString cfg.daemonNiceLevel)
         ]
         ++ optionals (cfg.schedulerHost != null) ["-s" cfg.schedulerHost]
         ++ optionals (cfg.netName != null) [ "-n" cfg.netName ]
