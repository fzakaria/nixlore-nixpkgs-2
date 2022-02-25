From: "Lara" <lara@uwu.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/misskey: Add documentation
Date: Fri, 25 Feb 2022 15:58:09 +0000
Message-ID: <161855.patch.5a588563dd9c@nixpkgs.nixlore.dev>
In-Reply-To: <161855@nixpkgs.nixlore.dev>
References: <161855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161855/commits/5a588563dd9c6156af8b9834cd9bd6e80fbbb892
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/misskey.nix |   1 +
 nixos/modules/services/networking/misskey.xml | 103 ++++++++++++++++++
 2 files changed, 104 insertions(+)
 create mode 100644 nixos/modules/services/networking/misskey.xml

diff --git a/nixos/modules/services/networking/misskey.nix b/nixos/modules/services/networking/misskey.nix
index 97176f3dd022..32d4f46cde61 100644
--- a/nixos/modules/services/networking/misskey.nix
+++ b/nixos/modules/services/networking/misskey.nix
@@ -66,4 +66,5 @@ in {
     };
   };
   meta.maintainers = with lib.maintainers; [ yuka ];
+  meta.doc = ./misskey.xml;
 }
diff --git a/nixos/modules/services/networking/misskey.xml b/nixos/modules/services/networking/misskey.xml
new file mode 100644
index 000000000000..2a436146ea10
--- /dev/null
+++ b/nixos/modules/services/networking/misskey.xml
@@ -0,0 +1,103 @@
+<section xmlns="http://docbook.org/ns/docbook" xmlns:xlink="http://www.w3.org/1999/xlink" xml:id="misskey">
+  <title>Misskey</title>
+  <para>
+    <link xlink:href="https://misskey-hub.net">Misskey</link> is an
+    ActivityPub Server.
+  </para>
+  <section xml:id="setting-up-misskey">
+    <title>Setting up Misskey</title>
+    <para>
+      Misskey needs PostgreSQL and Redis as dependencies.
+    </para>
+    <section xml:id="postgresql">
+      <title>PostgreSQL</title>
+      <para>
+        For PostgreSQL, add the following snippet to your
+        <literal>configuration.nix</literal>:
+      </para>
+      <programlisting language="bash">
+services.postgresql = {
+  enable = true;
+  ensureDatabases = [ &quot;misskey&quot; ];
+  ensureUsers = [
+    {
+      name = &quot;misskey&quot;;
+      ensurePermissions.&quot;DATABASE misskey&quot; = &quot;ALL PRIVILEGES&quot;;
+    }
+  ];
+};
+</programlisting>
+    </section>
+    <section xml:id="redis">
+      <title>Redis</title>
+      <para>
+        For Redis, add the following snippet to your
+        <literal>configuration.nix</literal>:
+      </para>
+      <programlisting language="bash">
+services.redis.servers.misskey = {
+  enable = true;
+  bind = &quot;127.0.0.1&quot;;
+  port = 16434;
+};
+</programlisting>
+    </section>
+    <section xml:id="nginx">
+      <title>nginx</title>
+      <para>
+        An example nginx config could look like the following:
+      </para>
+      <programlisting language="bash">
+services.nginx = {
+  enable = true;
+
+  recommendedTlsSettings = true;
+  recommendedOptimisation = true;
+  recommendedGzipSettings = true;
+  recommendedProxySettings = true;
+
+  nginx.virtualHosts.&quot;misskey.example.net&quot; = {
+    enableACME = true;
+    forceSSL = true;
+    locations = {
+      &quot;/&quot; = {
+        proxyPass = &quot;http://127.0.0.1:${toString config.services.misskey.settings.port}/&quot;;
+        proxyWebsockets = true;
+      };
+    };
+  };
+};
+</programlisting>
+    </section>
+    <section xml:id="misskey-1">
+      <title>Misskey</title>
+      <para>
+        Example misskey config:
+      </para>
+      <programlisting language="bash">
+services.misskey = {
+  enable = true;
+  settings = {
+    url = &quot;https://misskey.example.net/&quot;;
+    port = 11231;
+    id = &quot;aid&quot;;
+    db = {
+      host = &quot;/run/postgresql&quot;;
+      port = config.services.postgresql.port;
+      user = &quot;misskey&quot;;
+    };
+    redis = {
+      host = &quot;localhost&quot;;
+      port = config.services.redis.servers.misskey.port;
+    };
+  };
+};
+</programlisting>
+      <para>
+        Additional configuration options can be found on
+        <link xlink:href="https://github.com/misskey-dev/misskey/blob/develop/.config/example.yml">misskey's
+        GitHub repository</link>.
+      </para>
+    </section>
+  </section>
+</section>
