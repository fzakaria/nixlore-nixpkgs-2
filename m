From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/redis: enable sandbox mode
Date: Mon, 12 Apr 2021 09:00:26 +0000
Message-ID: <118961.rc611450182@nixpkgs.nixlore.dev>
In-Reply-To: <118961.rc611202967@nixpkgs.nixlore.dev>
References: <118961@nixpkgs.nixlore.dev> <118961.rc611202967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118961#discussion_r611450182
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

Working with this patch:
```diff --git a/nixos/modules/services/databases/redis.nix b/nixos/modules/services/databases/redis.nix
index 24fe4ab3cc2..5c96caf50d4 100644
--- a/nixos/modules/services/databases/redis.nix
+++ b/nixos/modules/services/databases/redis.nix
@@ -296,7 +296,8 @@ in
         # Access write directories
         UMask = "0077";
         # Capabilities
-        CapabilityBoundingSet = "";
+        AmbientCapabilities = [ "CAP_SYS_RESOURCE" ];
+        CapabilityBoundingSet = [ "CAP_SYS_RESOURCE" ];
         # Security
         NoNewPrivileges = true;
         # Sandboxing
@@ -304,7 +305,7 @@ in
         ProtectHome = true;
         PrivateTmp = true;
         PrivateDevices = true;
-        PrivateUsers = true;
+        PrivateUsers = false;
         ProtectClock = true;
         ProtectHostname = true;
         ProtectKernelLogs = true;
```
