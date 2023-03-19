From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/woodpecker: refactor to multi-agents setup
Date: Sun, 19 Mar 2023 21:07:23 +0000
Message-ID: <221877.rc1141468720@nixpkgs.nixlore.dev>
In-Reply-To: <221877.patch.6048912d8bdb@nixpkgs.nixlore.dev>
References: <221877@nixpkgs.nixlore.dev> <221877.patch.6048912d8bdb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221877#discussion_r1141468720
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/woodpecker/agents.nix b/nixos/modules/services/continuous-integration/woodpecker/agents.nix
> @@ -0,0 +1,134 @@
> [...]
> +        EnvironmentFile = lib.optional (agentCfg.environmentFile != null) agentCfg.environmentFile;
> +        ExecStart = lib.getExe agentCfg.package;
> +        Restart = "on-failure";
> +        RestartSec = 15;
> +        CapabilityBoundingSet = "";
> +        # Security
> +        NoNewPrivileges = true;
> +        # Sandboxing

```suggestion
        NoNewPrivileges = true;
```
almost all of these settings are somewhat security related
