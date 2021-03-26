From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PAM authentication for nginx not working on NixOS
Date: Fri, 26 Mar 2021 10:24:48 +0000
Message-ID: <117578.c808101344@nixpkgs.nixlore.dev>
In-Reply-To: <117578@nixpkgs.nixlore.dev>
References: <117578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/117578#issuecomment-808101344
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested disabling those systemd config options one-by-one. This the "maximal" configuration that didn't have the issue:

```
serviceConfig = {
  ExecStart = execCommand;
  ExecReload = [
    "${execCommand} -t"
    "${pkgs.coreutils}/bin/kill -HUP $MAINPID"
  ];
  Restart = "always";
  RestartSec = "10s";
  User = cfg.user;
  Group = cfg.group;
  RuntimeDirectory = "nginx";
  RuntimeDirectoryMode = "0750";
  CacheDirectory = "nginx";
  CacheDirectoryMode = "0750";
  LogsDirectory = "nginx";
  LogsDirectoryMode = "0750";
  AmbientCapabilities = [ "CAP_NET_BIND_SERVICE" "CAP_SYS_RESOURCE" ];
  CapabilityBoundingSet = [ "CAP_NET_BIND_SERVICE" "CAP_SYS_RESOURCE" ];
  ProtectSystem = "strict";  # OK
  ProtectHome = mkDefault true;  # OK
  PrivateTmp = true;  # OK
  ProtectControlGroups = true;  # OK
  PrivateMounts = true; # OK
};
```

Enabling any *single* one of the following triggered the original issue:

```
NoNewPrivileges = true; 
PrivateDevices = true;
ProtectHostname = true;
ProtectKernelTunables = true;
ProtectKernelModules = true;
RestrictAddressFamilies = [ "AF_UNIX" "AF_INET" "AF_INET6" ];
LockPersonality = true; 
MemoryDenyWriteExecute = !(builtins.any (mod: (mod.allowMemoryWriteExecute or false)) (optionals (cfg.package ? modules) cfg.package.modules));
RestrictRealtime = true; 
RestrictSUIDSGID = true;
SystemCallArchitectures = "native";
```

So, quite a lot of options that would need to be disabled..
