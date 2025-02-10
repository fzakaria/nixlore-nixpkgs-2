From: "leoperegrino" <leoperegrino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Transmission service fails to start inside a container
Date: Mon, 10 Feb 2025 03:31:08 +0000
Message-ID: <258793.c2646841052@nixpkgs.nixlore.dev>
In-Reply-To: <258793@nixpkgs.nixlore.dev>
References: <258793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258793#issuecomment-2646841052
X-GitHub-Login: leoperegrino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Artturin just kept getting `node '/run/transmission/run/host/.os-release-stage/': Read-only file system` stuff. 

My "fix" was setting this, lmao: 

```nix
        systemd.services.transmission.serviceConfig = {
          AmbientCapabilities = lib.mkForce null;
          BindPaths =  lib.mkForce null;
          BindReadOnlyPaths = lib.mkForce null;
          CapabilityBoundingSet = lib.mkForce null;
          DeviceAllow = lib.mkForce null;
          LockPersonality = lib.mkForce null;
          MemoryDenyWriteExecute = lib.mkForce null;
          MountAPIVFS = lib.mkForce null;
          NoNewPrivileges = lib.mkForce null;
          PrivateDevices = lib.mkForce null;
          PrivateMounts = lib.mkForce false;
          PrivateTmp = lib.mkForce null;
          PrivateUsers = lib.mkForce false;
          ProtectClock = lib.mkForce null;
          ProtectControlGroups = lib.mkForce null;
          ProtectHome = lib.mkForce null;
          ProtectHostname = lib.mkForce null;
          ProtectKernelLogs = lib.mkForce null;
          ProtectKernelModules = lib.mkForce null;
          ProtectKernelTunables = lib.mkForce null;
          ProtectSystem = lib.mkForce null;
          RemoveIPC = lib.mkForce null;
          RestrictAddressFamilies = lib.mkForce null;
          RestrictNamespaces = lib.mkForce null;
          RestrictRealtime = lib.mkForce null;
          RestrictSUIDSGID = lib.mkForce null;
          RootDirectory = lib.mkForce null;
          RootDirectoryStartOnly = lib.mkForce null;
          RuntimeDirectory = lib.mkForce null;
          RuntimeDirectoryMode = lib.mkForce null;
          StateDirectory = lib.mkForce null;
          StateDirectoryMode = lib.mkForce null;
          SystemCallArchitectures = lib.mkForce null;
          SystemCallFilter = lib.mkForce null;
          UMask = lib.mkForce null;
        };
```

though I think something less aggressive like  

```nix
systemd.services.transmission.serviceConfig = {
  PrivateMounts = lib.mkForce false;
  RootDirectory = lib.mkForce null;
  RootDirectoryStartOnly = lib.mkForce null;
  MountAPIVFS = lib.mkForce null;
};
```

should do the work.

I'm not very skilled with all the systemd-service-fu, just wanted to have a container working with transmission. That's why I tried to mimic all the *arr services which are very lean in their serviceConfig configuration[1] [2] [3] [4], meanwhile transmission has a [whopping 130 lines of parameters](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/services/torrent/transmission.nix#L368-L491)

Maybe for a container deployment that's not very necessary

[1]: https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/services/misc/sonarr.nix#L56-L67
[2]: https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/services/misc/radarr.nix#L55-L62
[3]: https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/services/misc/prowlarr.nix#L32-L38
[4]: https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/services/misc/bazarr.nix#L44-L60
