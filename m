From: "newAM" <newAM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nut: update forgotten FOD, various cleanups
Date: Sat, 15 Jul 2023 00:03:55 +0000
Message-ID: <233031.c1636572087@nixpkgs.nixlore.dev>
In-Reply-To: <233031@nixpkgs.nixlore.dev>
References: <233031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233031#issuecomment-1636572087
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My `upsdrv` service was exiting with `Driver exited abnormally` after this update.  I had to remove `"~@privileged"` from `systemd.services.upsdrv.serviceConfig.SystemCallFilter` to make it work again.

Incase someone has similar issues this is my systemd hardening of `upsdrv` after this update:

```nix
systemd.services.upsdrv.serviceConfig = {
  CapabilityBoundingSet = "";
  RestrictAddressFamilies = ["AF_INET" "AF_INET6" "AF_UNIX" "AF_NETLINK"];
  NoNewPrivileges = true;
  PrivateMounts = true;
  PrivateTmp = true;
  PrivateUsers = true;
  ProtectControlGroups = true;
  ProtectHome = true;
  ProtectKernelLogs = true;
  ProtectKernelModules = true;
  ProtectKernelTunables = true;
  ProtectSystem = "strict";
  BindPaths = ["/etc/nut/" "/var/lib/nut/" "/dev/"];
  MemoryDenyWriteExecute = true;
  LockPersonality = true;
  RemoveIPC = true;
  RestrictNamespaces = true;
  RestrictRealtime = true;
  RestrictSUIDSGID = true;
  SystemCallArchitectures = "native";
  SystemCallFilter = [
    "~@clock"
    "~@debug"
    "~@module"
    "~@mount"
    "~@raw-io"
    "~@reboot"
    "~@swap"
    "~@resources"
    "~@cpu-emulation"
    "~@obsolete"
  ];
  ProtectProc = "invisible";
  ProtectHostname = true;
  ProcSubset = "pid";
};
 ```
