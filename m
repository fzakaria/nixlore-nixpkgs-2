From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/slurm: rewrite module to RFC 0042 style settings
Date: Thu, 22 Dec 2022 17:02:28 +0000
Message-ID: <161815.rc1055666763@nixpkgs.nixlore.dev>
In-Reply-To: <161815.patch.769a76d6ba51@nixpkgs.nixlore.dev>
References: <161815@nixpkgs.nixlore.dev> <161815.patch.769a76d6ba51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161815#discussion_r1055666763
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/computing/slurm/slurm.nix b/nixos/modules/services/computing/slurm/slurm.nix
> @@ -258,13 +202,14 @@ in
> [...]
> -          used when <literal>procTrackType=proctrack/cgroup</literal>.
> -        '';
> +      settingsCgroup = mkOption {
> +        type = types.submodule {
> +          freeformType = settingsFormat.type;
> +
> +          options = {};
> +        };

```suggestion
        type = settingsFormat.type;
```
