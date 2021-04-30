From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: update hardening settings
Date: Fri, 30 Apr 2021 14:16:50 +0000
Message-ID: <121222.c830126442@nixpkgs.nixlore.dev>
In-Reply-To: <121222@nixpkgs.nixlore.dev>
References: <121222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121222#issuecomment-830126442
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for this PR.
Checking with this changes:
```diff
diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
index 51c2f3febdc..68fa28df445 100644
--- a/nixos/modules/services/web-servers/nginx/default.nix
+++ b/nixos/modules/services/web-servers/nginx/default.nix
@@ -819,6 +819,11 @@ in
         # Logs directory and mode
         LogsDirectory = "nginx";
         LogsDirectoryMode = "0750";
+        # Protect Paths
+        ProtectProc = "invisible";
+        ProcSubset = "pid";
+        # Access write directories
+        UMask = "0027";
         # Capabilities
         AmbientCapabilities = [ "CAP_NET_BIND_SERVICE" "CAP_SYS_RESOURCE" ];
         CapabilityBoundingSet = [ "CAP_NET_BIND_SERVICE" "CAP_SYS_RESOURCE" ];
@@ -830,17 +835,22 @@ in
         PrivateTmp = true;
         PrivateDevices = true;
         ProtectHostname = true;
+        ProtectClock = true;
         ProtectKernelTunables = true;
         ProtectKernelModules = true;
+        ProtectKernelLogs = true;
         ProtectControlGroups = true;
         RestrictAddressFamilies = [ "AF_UNIX" "AF_INET" "AF_INET6" ];
+        RestrictNamespaces = true;
         LockPersonality = true;
         MemoryDenyWriteExecute = !(builtins.any (mod: (mod.allowMemoryWriteExecute or false)) cfg.package.modules);
         RestrictRealtime = true;
         RestrictSUIDSGID = true;
+        RemoveIPC = true;
         PrivateMounts = true;
         # System Call Filtering
         SystemCallArchitectures = "native";
+        SystemCallFilter = "~@chown @clock @cpu-emulation @debug @ipc @keyring @module @mount @mount @obsolete @privileged @raw-io @reboot @setuid @swap";
       };
     };
```
Added `ProtectClock = true;` and `SystemCallFilter`: `@chown`, `@ipc` and `@mount`
`SystemCallFilter` `@system-service` Includes `@aio` and `@memlock` filter.
```
systemd-analyze syscall-filter

@system-service
    # General system service operations
    @aio
    @basic-io
    @chown
    @default
    @file-system
    @io-event
    @ipc
    @keyring
    @memlock
    @network-io
    @process
    @resources
    @setuid
    @signal
    @sync
    @timer
    capget
    capset
...
```

In some configurations nginx uses AIO:
```
location /video/ {
    sendfile       on;
    aio            threads;
}
```
I did not check the work of nginx with AIO. I did not find any obvious errors in the work of nginx.
