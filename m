From: "ElXreno" <ElXreno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bees: 0.6.3 -> 0.6.5
Date: Sat, 05 Jun 2021 15:38:57 +0000
Message-ID: <125810.rc646004520@nixpkgs.nixlore.dev>
In-Reply-To: <125810.patch.7b9df389829d@nixpkgs.nixlore.dev>
References: <125810@nixpkgs.nixlore.dev> <125810.patch.7b9df389829d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125810#discussion_r646004520
X-GitHub-Login: ElXreno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/bees.nix b/nixos/modules/services/misc/bees.nix
> @@ -87,37 +88,42 @@ in {
> [...]
> +            KillMode = "control-group";
> +            KillSignal = "SIGTERM";
> +            MemoryAccounting = true;
> +            Nice = 19;
> +            Restart = "on-abnormal";
> +            StartupCPUWeight = 25;
> +            StartupIOWeight = 25;
> +            SyslogIdentifier = "beesd"; # would otherwise be "bees-service-wrapper"

`SyslogIdentifier` changed from `bees` to `beesd` as in [upstream](https://github.com/Zygo/bees/blob/v0.6.5/scripts/beesd@.service.in#L8).
