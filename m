From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/mastodon: fix init db on remote postgresql
Date: Tue, 15 Nov 2022 18:41:38 +0000
Message-ID: <117126.rc1023143306@nixpkgs.nixlore.dev>
In-Reply-To: <117126.rc1022932385@nixpkgs.nixlore.dev>
References: <117126@nixpkgs.nixlore.dev> <117126.rc1022932385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117126#discussion_r1023143306
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/web-apps/mastodon-ext.nix b/nixos/tests/web-apps/mastodon-ext.nix
> @@ -0,0 +1,253 @@
> [...]
> +
> +      security = {
> +        pki.certificateFiles = [ "${test-certificates}/root_ca.crt" ];
> +      };
> +    };
> +  };
> +
> +  testScript = ''

The test script is slightly different:
```diff
--- test1       2022-11-15 18:38:19.452250259 +0000
+++ test2       2022-11-15 18:38:39.520217996 +0000
@@ -4,9 +4,12 @@
     ca.wait_for_unit("step-ca.service")
     ca.wait_for_open_port(8443)

-    server.wait_for_unit("acme-finished-mastodon.local.target")
+    database.wait_for_unit("postgresql.service")
+    database.wait_for_open_port(5432)
+
+    nginx.wait_for_unit("acme-finished-mastodon.local.target")
+
     server.wait_for_unit("redis-mastodon.service")
-    server.wait_for_unit("postgresql.service")
     server.wait_for_unit("mastodon-sidekiq.service")
     server.wait_for_unit("mastodon-streaming.service")
     server.wait_for_unit("mastodon-web.service")
@@ -45,4 +48,6 @@
     ca.shutdown()
     server.shutdown()
     client.shutdown()
+    database.shutdown()
+    nginx.shutdown()
   '';
```
How to implement in one file do not know
