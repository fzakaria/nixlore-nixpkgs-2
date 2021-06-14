From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ucarp: init at 1.5.2 / nixos/ucarp: init / nixos/test/ucarp: init
Date: Mon, 14 Jun 2021 12:54:56 +0000
Message-ID: <126785.rc650920932@nixpkgs.nixlore.dev>
In-Reply-To: <126785.patch.8673a40eda67@nixpkgs.nixlore.dev>
References: <126785@nixpkgs.nixlore.dev> <126785.patch.8673a40eda67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126785#discussion_r650920932
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ucarp.nix b/nixos/modules/services/networking/ucarp.nix
> @@ -0,0 +1,166 @@
> [...]
> +      "--deadratio=${toString cfg.deadratio}"
> +    ] ++
> +    (optional cfg.preempt "--preempt") ++
> +    (optional cfg.neutral "--neutral") ++
> +    (optional cfg.shutdown "--shutdown") ++
> +    (optional cfg.ignoreIfState "--ignoreifstate") ++
> +    (optional cfg.noMcast "--nomcast") ++
> +    (optional (cfg.extraParam != null) "--xparam=${cfg.extraParam}")

```suggestion
    ] ++ (optional cfg.preempt "--preempt")
    ++ (optional cfg.neutral "--neutral")
    ++ (optional cfg.shutdown "--shutdown")
    ++ (optional cfg.ignoreIfState "--ignoreifstate")
    ++ (optional cfg.noMcast "--nomcast")
    ++ (optional (cfg.extraParam != null) "--xparam=${cfg.extraParam}")
```
