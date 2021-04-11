From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/redis: enable sandbox mode
Date: Sun, 11 Apr 2021 19:47:03 +0000
Message-ID: <118961.rc611237102@nixpkgs.nixlore.dev>
In-Reply-To: <118961.rc611202967@nixpkgs.nixlore.dev>
References: <118961@nixpkgs.nixlore.dev> <118961.rc611202967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118961#discussion_r611237102
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/redis.nix b/nixos/modules/services/databases/redis.nix
> @@ -295,6 +295,32 @@ in
> [...]
> +        LockPersonality = true;
> +        MemoryDenyWriteExecute = true;
> +        RestrictRealtime = true;
> +        RestrictSUIDSGID = true;
> +        PrivateMounts = true;
> +        # System Call Filtering
> +        SystemCallArchitectures = "native";
> +        SystemCallFilter = "~@clock @cpu-emulation @debug @keyring @memlock @module @mount @obsolete @privileged @raw-io @reboot @resources @setuid @swap";

I can't check.
```diff --git a/nixos/modules/services/databases/redis.nix b/nixos/modules/services/databases/redis.nix
index 24fe4ab3cc2..46d021209f8 100644
--- a/nixos/modules/services/databases/redis.nix
+++ b/nixos/modules/services/databases/redis.nix
@@ -282,7 +282,7 @@ in
       '';

       serviceConfig = {
-        ExecStart = "${cfg.package}/bin/redis-server /run/redis/redis.conf";
+        ExecStart = "${pkgs.strace}/bin/strace -e setrlimit -ff -o /var/lib/redis/trace ${cfg.package}/bin/redis-server /run/redis/redis.conf";
         Type = "notify";
         # User and group
         User = "redis";
```
Result:
```
redis.service: Failed with result 'core-dump'.
```
