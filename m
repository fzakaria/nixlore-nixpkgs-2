From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/unifi: harden service
Date: Thu, 20 May 2021 08:58:23 +0000
Message-ID: <118855.c844882624@nixpkgs.nixlore.dev>
In-Reply-To: <118855@nixpkgs.nixlore.dev>
References: <118855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118855#issuecomment-844882624
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for this PR! I was just about to create a PR as well. I've been using the following module:

```nix
{ config, lib, ... }:
with lib;
{
  config = mkIf config.services.unifi.enable {
    systemd.services.unifi.serviceConfig = {
      # Hardening
      AmbientCapabilities = "";
      CapabilityBoundingSet = "";
      # ProtectClock= adds DeviceAllow=char-rtc r
      DeviceAllow = "";
      DevicePolicy = "closed";
      LockPersonality = true;
      NoNewPrivileges = true;
      PrivateDevices = true;
      PrivateMounts = true;
      PrivateTmp = true;
      PrivateUsers = true;
      ProtectClock = true;
      ProtectControlGroups = true;
      ProtectHome = true;
      ProtectHostname = true;
      ProtectKernelLogs = true;
      ProtectKernelModules = true;
      ProtectKernelTunables = true;
      ProtectSystem = "strict";
      RemoveIPC = true;
      RestrictNamespaces = true;
      RestrictRealtime = true;
      RestrictSUIDSGID = true;
      SystemCallErrorNumber = "EPERM";
      SystemCallFilter = [ "@system-service" ];

      # Required for ProtectSystem=strict
      BindPaths = [ "/var/lib/unifi" ];

      # Needs network access
      PrivateNetwork = false;
      # Cannot be true due to OpenJDK
      MemoryDenyWriteExecute = false;
    };
  };
}
```
