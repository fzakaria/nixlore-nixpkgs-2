From: "hax404" <hax404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add TerminusDB
Date: Sat, 12 Nov 2022 22:23:59 +0000
Message-ID: <200913.rc1020813044@nixpkgs.nixlore.dev>
In-Reply-To: <200913.patch.2d778b1b4e2e@nixpkgs.nixlore.dev>
References: <200913@nixpkgs.nixlore.dev> <200913.patch.2d778b1b4e2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200913#discussion_r1020813044
X-GitHub-Login: hax404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/terminusdb.nix b/nixos/modules/services/databases/terminusdb.nix
> @@ -0,0 +1,63 @@
> [...]
> +      wantedBy = [ "multi-user.target" ];
> +      after = [ "network.target" ];
> +      environment = {
> +        #https://terminusdb.com/docs/guides/interface-guides/cli#environment
> +        TERMINUSDB_SERVER_NAME = "0.0.0.0";
> +        TERMINUSDB_SERVER_PORT = "${toString cfg.port}";
> +      };
> +      serviceConfig = {

You can use `DynamicUser = true` to let systemd give the service its system user. So you don't need to care about the user creation. In addition, you can use the following hardening parameters to go down to a score of 1.1:
```nix
SystemCallFilter = [
  "@system-service"
  "~@privileged"
  "~@resources"
];
MemoryDenyWriteExecute = true;
RestrictRealtime = true;
RestrictSUIDSGID = true;
ProtectHostname = true;
ProtectKernelModules = true;
ProtectKernelTunables = true;
RestrictNamespaces = true;
NoNewPrivileges = true;
ProtectControlGroups = true;
SystemCallArchitectures = "native";
PrivateTmp = true;
LockPersonality = true;
ProtectSystem = true;
PrivateUsers = true;
ProtectProc = "invisible";
RestrictAddressFamilies = [
  "AF_INET"
  "AF_INET6"
];
ProtectHome = true;
ProtectKernelLogs = true;
PrivateDevices = true;
ProtectClock = true;
DevicePolicy = "closed";
ProcSubset = "pid";
```
