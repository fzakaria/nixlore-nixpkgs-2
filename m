From: "David Warde-Farley" <dwf@google.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] caddy: Omit `--adapter` from invocations if empty string supplied
Date: Sun, 02 Jan 2022 01:35:22 +0000
Message-ID: <153147.patch.425d4cb2a3cf@nixpkgs.nixlore.dev>
In-Reply-To: <153147@nixpkgs.nixlore.dev>
References: <153147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153147/commits/425d4cb2a3cf2dabfe8af9d186b87bbab4befc90
X-GitHub-Login: dwf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows specifying configuration in the natively processed Caddy JSON format.

Fixes #153142.
---
 .../services/web-servers/caddy/default.nix    | 24 ++++++++++++-------
 1 file changed, 16 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/services/web-servers/caddy/default.nix b/nixos/modules/services/web-servers/caddy/default.nix
index e364cb33be30..4bd58d9116fb 100644
--- a/nixos/modules/services/web-servers/caddy/default.nix
+++ b/nixos/modules/services/web-servers/caddy/default.nix
@@ -165,10 +165,19 @@ in
         See <https://caddyserver.com/docs/config-adapters>
         for the full list.
 
-        ::: {.note}
-        Any value other than `caddyfile` is only valid when
-        providing your own {option}`configFile`.
-        :::
+        If the empty string is specified, the <literal>--adapter</literal>
+        argument is omitted when starting or restarting Caddy. Notably, this
+        allows specification of a configuration file in Caddy's native JSON
+        format, as long as the filename does not start with
+        <literal>Caddyfile</literal> (in which case the
+        <literal>caddyfile</literal> adapter is implicitly enabled). See
+        <link xlink:href="https://caddyserver.com/docs/command-line#caddy-run"/>
+        for details.
+
+        <note><para>
+          Any value other than <literal>caddyfile</literal> is only valid when
+          providing your own <option>configFile</option>.
+        </para></note>
       '';
     };
 
@@ -295,10 +304,9 @@ in
       serviceConfig = {
         # https://www.freedesktop.org/software/systemd/man/systemd.service.html#ExecStart=
         # If the empty string is assigned to this option, the list of commands to start is reset, prior assignments of this option will have no effect.
-        ExecStart = [ "" "${cfg.package}/bin/caddy run --config ${cfg.configFile} --adapter ${cfg.adapter} ${optionalString cfg.resume "--resume"}" ];
-        ExecReload = [ "" "${cfg.package}/bin/caddy reload --config ${cfg.configFile} --adapter ${cfg.adapter} --force" ];
-
-        ExecStartPre = "${cfg.package}/bin/caddy validate --config ${cfg.configFile} --adapter ${cfg.adapter}";
+        ExecStart = [ "" ''${cfg.package}/bin/caddy run --config ${cfg.configFile} ${optionalString (cfg.adapter != "") "--adapter ${cfg.adapter}"} ${optionalString cfg.resume "--resume"}'' ];
+        ExecReload = [ "" ''${cfg.package}/bin/caddy reload --config ${cfg.configFile} ${optionalString (cfg.adapter != "") "--adapter ${cfg.adapter}"} --force'' ];
+        ExecStartPre = ''${cfg.package}/bin/caddy validate --config ${cfg.configFile} ${optionalString (cfg.adapter != "") "--adapter ${cfg.adapter}"}'';
         User = cfg.user;
         Group = cfg.group;
         ReadWriteDirectories = cfg.dataDir;
