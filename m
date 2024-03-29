From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/netbird-server: init module
Date: Fri, 29 Mar 2024 12:55:22 +0000
Message-ID: <247118.rc1544472701@nixpkgs.nixlore.dev>
In-Reply-To: <247118.patch.6d91c95fce27@nixpkgs.nixlore.dev>
References: <247118@nixpkgs.nixlore.dev> <247118.patch.6d91c95fce27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247118#discussion_r1544472701
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netbird/management.nix b/nixos/modules/services/networking/netbird/management.nix
> @@ -0,0 +1,428 @@
> [...]
> +
> +      after = [ "network.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +      restartTriggers = [ managementFile ];
> +
> +      preStart = genJqSecretsReplacementSnippet managementConfig "${stateDir}/management.json";
> +
> +      serviceConfig = {

We should add systemd hardening:
```nix
         # hardening
          LockPersonality = true;
          MemoryDenyWriteExecute = true;
          NoNewPrivileges = true;
          PrivateMounts = true;
          PrivateTmp = true;
          ProtectClock = true;
          ProtectControlGroups = true;
          ProtectHome = true;
          ProtectHostname = true;
          ProtectKernelLogs = true;
          ProtectKernelModules = true;
          ProtectKernelTunables = true;
          ProtectSystem = true;
          RemoveIPC = true;
          RestrictNamespaces = true;
          RestrictRealtime = true;
          RestrictSUIDSGID = true;
```
These definitely should be set as they are taken from netbird upstream, there are more we could and probably should enable, but I haven't tested them all.
