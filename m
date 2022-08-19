From: "snaar" <snaar@snaar.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/services.zerotierone: add localConfSourcePath option; improve docs on existing joinNetworks option
Date: Fri, 19 Aug 2022 00:32:12 +0000
Message-ID: <187373.patch.e912b38384f3@nixpkgs.nixlore.dev>
In-Reply-To: <187373@nixpkgs.nixlore.dev>
References: <187373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187373/commits/e912b38384f3679f27926a985165208e15bf73aa
X-GitHub-Login: snaar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ZeroTier has optional config that it reads from /var/lib/zerotier-one/local.conf file. This change adds ability to provide that file via an option.
Also added an assert that sanity checks that this is not overwriting user-created file in there from before.

Docs update addresses comments in 61079 - the option is impure and should at least be documented as such.
---
 .../from_md/release-notes/rl-2211.section.xml | 11 ++++
 .../manual/release-notes/rl-2211.section.md   |  5 ++
 .../services/networking/zerotierone.nix       | 52 +++++++++++++++++--
 3 files changed, 63 insertions(+), 5 deletions(-)

diff --git a/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml
index ad241fa6e5a1..9994d16855c3 100644
--- a/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml
+++ b/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml
@@ -653,6 +653,17 @@
           which no longer has a downgrade path to releases 1.2 or older.
         </para>
       </listitem>
+      <listitem>
+        <para>
+          Introduced
+          <literal>services.zerotierone.localConfSourcePath</literal>
+          option, which controls generation of the
+          <literal>/var/lib/zerotier-one/local.conf</literal> file. If
+          you have previously manually placed a local.conf file there,
+          an assertion failure will be triggered and you will be
+          required to switch to using the option instead.
+        </para>
+      </listitem>
     </itemizedlist>
   </section>
 </section>
diff --git a/nixos/doc/manual/release-notes/rl-2211.section.md b/nixos/doc/manual/release-notes/rl-2211.section.md
index b9ae7f5586f9..1643a2ee01d9 100644
--- a/nixos/doc/manual/release-notes/rl-2211.section.md
+++ b/nixos/doc/manual/release-notes/rl-2211.section.md
@@ -216,4 +216,9 @@ Use `configure.packages` instead.
 
 - The `nomad` package now defaults to 1.3, which no longer has a downgrade path to releases 1.2 or older.
 
+- Introduced `services.zerotierone.localConfSourcePath` option, which controls generation of
+  the `/var/lib/zerotier-one/local.conf` file. If you have previously manually placed a
+  local.conf file there, an assertion failure will be triggered and you will be required to
+  switch to using the option instead.
+
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/nixos/modules/services/networking/zerotierone.nix b/nixos/modules/services/networking/zerotierone.nix
index 30f75cd85d43..064de7d350be 100644
--- a/nixos/modules/services/networking/zerotierone.nix
+++ b/nixos/modules/services/networking/zerotierone.nix
@@ -13,7 +13,8 @@ in
     example = [ "a8a2c3c10c1a68de" ];
     type = types.listOf types.str;
     description = lib.mdDoc ''
-      List of ZeroTier Network IDs to join on startup
+      List of ZeroTier Network IDs to join on startup. This option is impure.
+      To actually leave a network after removing it from this list, you will have to manually run `zerotier-cli leave <NETWORK_ID>`.
     '';
   };
 
@@ -34,8 +35,38 @@ in
     '';
   };
 
+  options.services.zerotierone.localConfSourcePath = mkOption {
+    default = null;
+    type = types.nullOr types.path;
+    description = lib.mdDoc ''
+      Optional path to a file to be used as source of the local.conf file. Contents will be copied into /var/lib/zerotier-one/local.conf file.
+    '';
+  };
+
   config = mkIf cfg.enable {
-    systemd.services.zerotierone = {
+    assertions = [ {
+      assertion = (pathExists /var/lib/zerotier-one/local.conf) -> (
+        pathExists /var/lib/zerotier-one/local.conf.managed-by-nixos
+      );
+      message = ''
+        Found /var/lib/zerotier-one/local.conf file but no
+          /var/lib/zerotier-one/local.conf.managed-by-nixos file found. This can
+          happen when updating to a newer version of zerotierone module (which now
+          manages the local.conf file itself), while having previously manually
+          created /var/lib/zerotier-one/local.conf yourself. To proceed, please
+          copy the local.conf file elsewhere (such as into /etc/nixos) and point
+          to the file via options.services.zerotierone.localConfSourcePath option.
+      '';
+    } ];
+
+    systemd.services.zerotierone = let
+      # make sure changes to the contents of the source file are noticed;
+      # note that it needs to be used to "work", so echo it below;
+      # also note that hashFile tolerates null argument;
+      # this also serves as a check that file exists if specified
+      localConfHash = builtins.hashFile "sha512" cfg.localConfSourcePath;
+    in
+    {
       description = "ZeroTierOne";
 
       wantedBy = [ "multi-user.target" ];
@@ -48,9 +79,20 @@ in
         mkdir -p /var/lib/zerotier-one/networks.d
         chmod 700 /var/lib/zerotier-one
         chown -R root:root /var/lib/zerotier-one
-      '' + (concatMapStrings (netId: ''
-        touch "/var/lib/zerotier-one/networks.d/${netId}.conf"
-      '') cfg.joinNetworks);
+        touch /var/lib/zerotier-one/local.conf.managed-by-nixos
+      '' + (
+        concatMapStrings (netId: ''
+          touch "/var/lib/zerotier-one/networks.d/${netId}.conf"
+        '') cfg.joinNetworks
+      ) + (
+        if (cfg.localConfSourcePath != null) then ''
+          echo "local.conf hash: ${localConfHash}"
+          cat ${escapeShellArg cfg.localConfSourcePath} > /var/lib/zerotier-one/local.conf
+        '' else ''
+          echo "{}" > /var/lib/zerotier-one/local.conf
+        ''
+      );
+
       serviceConfig = {
         ExecStart = "${cfg.package}/bin/zerotier-one -p${toString cfg.port}";
         Restart = "always";
