From: "David Warde-Farley" <dwf@google.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Fix docs.
Date: Sun, 02 Jan 2022 01:35:24 +0000
Message-ID: <153147.patch.43d991e70c66@nixpkgs.nixlore.dev>
In-Reply-To: <153147@nixpkgs.nixlore.dev>
References: <153147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153147/commits/43d991e70c66d3e77199ac1cc82c24d407375cdf
X-GitHub-Login: dwf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/web-servers/caddy/default.nix    | 26 +++++++++----------
 1 file changed, 12 insertions(+), 14 deletions(-)

diff --git a/nixos/modules/services/web-servers/caddy/default.nix b/nixos/modules/services/web-servers/caddy/default.nix
index d92fe698c5f6..e1456091717d 100644
--- a/nixos/modules/services/web-servers/caddy/default.nix
+++ b/nixos/modules/services/web-servers/caddy/default.nix
@@ -159,26 +159,24 @@ in
 
     adapter = mkOption {
       default = null;
-      example = "nginx";
+      example = literalExpression "nginx";
       type = with types; nullOr str;
-      description = ''
+      description = lib.mdDoc ''
         Name of the config adapter to use.
         See <https://caddyserver.com/docs/config-adapters>
         for the full list.
 
-        If <literal>null</literal> is specified, the <literal>--adapter</literal>
-        argument is omitted when starting or restarting Caddy. Notably, this
-        allows specification of a configuration file in Caddy's native JSON
-        format, as long as the filename does not start with
-        <literal>Caddyfile</literal> (in which case the
-        <literal>caddyfile</literal> adapter is implicitly enabled). See
-        <link xlink:href="https://caddyserver.com/docs/command-line#caddy-run"/>
-        for details.
+        If `null` is specified, the `--adapter` argument is omitted when
+        starting or restarting Caddy. Notably, this allows specification of a
+        configuration file in Caddy's native JSON format, as long as the
+        filename does not start with `Caddyfile` (in which case the `caddyfile`
+        adapter is implicitly enabled). See
+        <https://caddyserver.com/docs/command-line#caddy-run> for details.
 
-        <note><para>
-          Any value other than <literal>null</literal> or <literal>caddyfile</literal>
-          is only valid when providing your own <option>configFile</option>.
-        </para></note>
+        ::: {.note}
+        Any value other than `null` or `caddyfile` is only valid when providing
+        your own `configFile`.
+        :::
       '';
     };
 
