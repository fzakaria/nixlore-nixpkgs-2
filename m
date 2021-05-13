From: "Pamplemousse" <xav.maso@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nixos/services/btrbk: Rename option for constistency
Date: Thu, 13 May 2021 15:50:24 +0000
Message-ID: <122847.patch.f8501b18916f@nixpkgs.nixlore.dev>
In-Reply-To: <122847@nixpkgs.nixlore.dev>
References: <122847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122847/commits/f8501b18916f2abc7818da781530ca663b7ce302
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Pamplemousse <xav.maso@gmail.com>
---
 .../doc/manual/from_md/release-notes/rl-2111.section.xml  | 7 +++++++
 nixos/doc/manual/release-notes/rl-2111.section.md         | 2 ++
 nixos/modules/services/backup/btrbk.nix                   | 8 ++++++--
 3 files changed, 15 insertions(+), 2 deletions(-)

diff --git a/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml
index 0313f1d34519..295eb09817d8 100644
--- a/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml
+++ b/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml
@@ -756,6 +756,13 @@
           this up.
         </para>
       </listitem>
+      <listitem>
+        <para>
+          The option <literal>services.btrbk.nice</literal> has been
+          renamed to
+          <link xlink:href="options.html#opt-services.btrbk.daemonNiceLevel">services.btrbk.daemonNiceLevel</link>.
+        </para>
+      </listitem>
       <listitem>
         <para>
           The option <literal>services.freenet.nice</literal> has been
diff --git a/nixos/doc/manual/release-notes/rl-2111.section.md b/nixos/doc/manual/release-notes/rl-2111.section.md
index 03b3c02d7943..b9f919344977 100644
--- a/nixos/doc/manual/release-notes/rl-2111.section.md
+++ b/nixos/doc/manual/release-notes/rl-2111.section.md
@@ -195,6 +195,8 @@ pt-services.clipcat.enable).
 
 - The [services.syncoid.enable](options.html#opt-services.syncoid.enable) module now properly drops ZFS permissions after usage. Before it delegated permissions to whole pools instead of datasets and didn't clean up after execution. You can manually look this up for your pools by running `zfs allow your-pool-name` and use `zfs unallow syncoid your-pool-name` to clean this up.
 
+- The option `services.btrbk.nice` has been renamed to [services.btrbk.daemonNiceLevel](options.html#opt-services.btrbk.daemonNiceLevel).
+
 - The option `services.freenet.nice` has been renamed to [services.freenet.daemonNiceLevel](options.html#opt-services.freenet.daemonNiceLevel).
 
 - The option `services.icecream.nice` has been renamed to [services.icecream.daemonNiceLevel](options.html#opt-services.icecream.daemonNiceLevel).
diff --git a/nixos/modules/services/backup/btrbk.nix b/nixos/modules/services/backup/btrbk.nix
index f262a5820063..13ddde9f9443 100644
--- a/nixos/modules/services/backup/btrbk.nix
+++ b/nixos/modules/services/backup/btrbk.nix
@@ -54,6 +54,10 @@ let
     '';
 in
 {
+  imports = [
+    (mkRenamedOptionModule [ "services" "btrbk" "niceness" ] [ "services" "btrbk" "daemonNiceLevel" ])
+  ];
+
   options = {
     services.btrbk = {
       extraPackages = mkOption {
@@ -62,7 +66,7 @@ in
         default = [ ];
         example = literalExample "[ pkgs.xz ]";
       };
-      niceness = mkOption {
+      daemonNiceLevel = mkOption {
         description = "Niceness for local instances of btrbk. Also applies to remote ones connecting via ssh when positive.";
         type = types.ints.between (-20) 19;
         default = 10;
@@ -193,7 +197,7 @@ in
               Group = "btrbk";
               Type = "oneshot";
               ExecStart = "${pkgs.btrbk}/bin/btrbk -c /etc/btrbk/${name}.conf run";
-              Nice = cfg.niceness;
+              Nice = cfg.daemonNiceLevel;
               IOSchedulingClass = cfg.ioSchedulingClass;
               StateDirectory = "btrbk";
             };
