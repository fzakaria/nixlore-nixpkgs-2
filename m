From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon: sync nginx configuration with upstream's recommendation
Date: Sat, 21 Oct 2023 11:13:22 +0000
Message-ID: <198130.c1773759095@nixpkgs.nixlore.dev>
In-Reply-To: <198130@nixpkgs.nixlore.dev>
References: <198130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198130#issuecomment-1773759095
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased PR.
Update nginx configuration:
```diff
diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
index 52a2708bde64..f5756b339396 100644
--- a/nixos/modules/services/web-apps/mastodon.nix
+++ b/nixos/modules/services/web-apps/mastodon.nix
@@ -789,6 +789,9 @@ in {
       upstreams = {
         "backend-mastodon-streaming" = {
           servers = { ${if cfg.enableUnixSocket then "unix:/run/mastodon-streaming/streaming.socket" else "127.0.0.1:${toString cfg.streamingPort}"} = { fail_timeout = "0"; }; };
+          extraConfig = ''
+            least_conn;
+          '';
         };
         "backend-mastodon-web" = {
           servers = { ${if cfg.enableUnixSocket then "unix:/run/mastodon-web/web.socket" else "127.0.0.1:${toString cfg.webPort}"} = { fail_timeout = "0"; }; };

```

cc @erictapen
