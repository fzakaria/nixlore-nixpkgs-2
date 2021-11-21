From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Conduit (Part 1)
Date: Sun, 21 Nov 2021 00:36:08 +0000
Message-ID: <144553.rc753730561@nixpkgs.nixlore.dev>
In-Reply-To: <144553.rc753717668@nixpkgs.nixlore.dev>
References: <144553@nixpkgs.nixlore.dev> <144553.rc753717668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144553#discussion_r753730561
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/matrix-conduit.nix b/nixos/modules/services/misc/matrix-conduit.nix
> @@ -0,0 +1,142 @@
> [...]
> +        documentation = [ "https://gitlab.com/famedly/conduit/" ];
> +        wantedBy = [ "multi-user.target" ];
> +        environment = lib.mkMerge ([
> +          { CONDUIT_CONFIG = configFile; }
> +          cfg.extraEnvironment
> +        ]);
> +        serviceConfig = {
> +          DynamicUser = true;

I think everything except the system call filter (which doesn't work yet) could be done. This would need quite some testing though.
```diff
diff --git a/nixos/modules/services/misc/matrix-conduit.nix b/nixos/modules/services/misc/matrix-conduit.nix
index 3f62f3aea87..69622f0381e 100644
--- a/nixos/modules/services/misc/matrix-conduit.nix
+++ b/nixos/modules/services/misc/matrix-conduit.nix
@@ -129,24 +129,31 @@ in
           User = "conduit";
           LockPersonality = true;
           MemoryDenyWriteExecute = true;
+          CapabilityBoundingSet = "";
+          DevicePolicy = "strict";
+          DeviceAllow = [ "/dev/urandom" "/dev/random" "/dev/stdin" "/dev/stdout" "/dev/stderr" ];
           ProtectClock = true;
           ProtectControlGroups = true;
+          ProtectHome = true;
           ProtectHostname = true;
           ProtectKernelLogs = true;
           ProtectKernelModules = true;
           ProtectKernelTunables = true;
+          ProtectProc = "invisible";
           PrivateDevices = true;
           PrivateMounts = true;
           PrivateUsers = true;
+          ProcSubset = "pid";
           RestrictAddressFamilies = [ "AF_INET" "AF_INET6" ];
           RestrictNamespaces = true;
           RestrictRealtime = true;
           SystemCallArchitectures = "native";
           SystemCallFilter = [
-            "@system-service"
-            "~@privileged"
+            # inspiration: systemd-analyze syscall-filter
+            "@default @basic-io @chown @file-system @io-event @network-io @process @signal @sync mprotect"
           ];
           StateDirectory = "matrix-conduit";
+          UMask = "0077";
           ExecStart = "${cfg.package}/bin/conduit";
           Restart = "on-failure";
           RestartSec = 10;

```
