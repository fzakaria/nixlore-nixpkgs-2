From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon: use unix socket for redis
Date: Mon, 30 Jan 2023 15:06:44 +0000
Message-ID: <117501.rc1090746774@nixpkgs.nixlore.dev>
In-Reply-To: <117501.rc1089531499@nixpkgs.nixlore.dev>
References: <117501@nixpkgs.nixlore.dev> <117501.rc1089531499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117501#discussion_r1090746774
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
> @@ -4,7 +4,8 @@ let
>    cfg = config.services.mastodon;
>    opt = options.services.mastodon;
>  
> -  # We only want to create a database if we're actually going to connect to it.
> +  # We only want to create a Redis and PostgreSQL databases if we're actually going to connect to it local.
> +  redisActuallyCreateLocally = cfg.redis.createLocally && (cfg.redis.host == "127.0.0.1" || cfg.redis.enableUnixSocket);

Making this variant is problematic.
With use this patch:
```diff
@@ -5,7 +5,7 @@ let
   opt = options.services.mastodon;

   # We only want to create a Redis and PostgreSQL databases if we're actually going to connect to it local.
-  redisActuallyCreateLocally = cfg.redis.createLocally && (cfg.redis.host == "127.0.0.1" || cfg.redis.enableUnixSocket);
+  redisActuallyCreateLocally = cfg.redis.createLocally && (cfg.redis.host == "127.0.0.1" || cfg.redis.host == "::1" || cfg.redis.host == "localhost" || cfg.redis.enableUnixSocket);
   databaseActuallyCreateLocally = cfg.database.createLocally && cfg.database.host == "/run/postgresql";

   env = {
@@ -525,7 +521,7 @@ in {
   config = lib.mkIf cfg.enable {
     assertions = [
       {
-        assertion = !redisActuallyCreateLocally -> (cfg.redis.host != "127.0.0.1" && cfg.redis.port != null);
+        assertion = !redisActuallyCreateLocally -> (cfg.redis.host != "127.0.0.1" && cfg.redis.host != "::1" && cfg.redis.host != "localhost" && cfg.redis.port != null);
         message = ''
           <option>services.mastodon.redis.host</option> and <option>services.mastodon.redis.port</option>
             needs to be set if <option>services.mastodon.redis.createLocally</option> is not enabled.
@@ -778,6 +774,7 @@ in {
         enable = true;
       }
       (lib.mkIf (!cfg.redis.enableUnixSocket) {
+        bind = cfg.redis.host;
         port = cfg.redis.port;
       })
     ]);

```
And `services.mastodon.redis.host`parametr using values `"localhost"`, `::1` or `[::1]`, then we get these errors
```
mastodon-init-db-start[45836]: rails aborted!
mastodon-init-db-start[45836]: URI::InvalidURIError: bad URI(is not URI?): "redis://::1:31630/0"
```
or
```
run-streaming.sh[46469]: ERR! Redis Client Error! Error: getaddrinfo ENOTFOUND [::1]
run-streaming.sh[46469]: ERR! Redis Client Error!     at GetAddrInfoReqWrap.onlookup [as oncomplete] (node:dns:107:26)
run-streaming.sh[46469]: ERR! Redis Client Error!  Error: getaddrinfo ENOTFOUND [::1]
run-streaming.sh[46469]: ERR! Redis Client Error!     at GetAddrInfoReqWrap.onlookup [as oncomplete] (node:dns:107:26) {
run-streaming.sh[46469]: ERR! Redis Client Error!   errno: -3008,
run-streaming.sh[46469]: ERR! Redis Client Error!   code: 'ENOTFOUND',
run-streaming.sh[46469]: ERR! Redis Client Error!   syscall: 'getaddrinfo',
run-streaming.sh[46469]: ERR! Redis Client Error!   hostname: '[::1]'
run-streaming.sh[46469]: ERR! Redis Client Error! }
```
```
run-streaming.sh[46469]: ERR! Redis Client Error! Error: getaddrinfo ENOTFOUND ::1:31630
run-streaming.sh[46469]: ERR! Redis Client Error!     at GetAddrInfoReqWrap.onlookup [as oncomplete] (node:dns:107:26)
run-streaming.sh[46469]: ERR! Redis Client Error!  Error: getaddrinfo ENOTFOUND ::1:31630
run-streaming.sh[46469]: ERR! Redis Client Error!     at GetAddrInfoReqWrap.onlookup [as oncomplete] (node:dns:107:26) {
run-streaming.sh[46469]: ERR! Redis Client Error!   errno: -3008,
run-streaming.sh[46469]: ERR! Redis Client Error!   code: 'ENOTFOUND',
run-streaming.sh[46469]: ERR! Redis Client Error!   syscall: 'getaddrinfo',
run-streaming.sh[46469]: ERR! Redis Client Error!   hostname: '::1:31630'
run-streaming.sh[46469]: ERR! Redis Client Error! }
```
The `mastodon-init-db-start` service requires an IPv6 address in the format `[::1]`, and the rest services in this format - `::1`.
