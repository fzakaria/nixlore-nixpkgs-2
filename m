From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/services.tinc: Add all generated /etc/ files to restartTriggers
Date: Mon, 31 Oct 2022 11:32:21 +0000
Message-ID: <169887.rc1009311931@nixpkgs.nixlore.dev>
In-Reply-To: <169887.patch.d9d1f16f01f4@nixpkgs.nixlore.dev>
References: <169887@nixpkgs.nixlore.dev> <169887.patch.d9d1f16f01f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169887#discussion_r1009311931
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tinc.nix b/nixos/modules/services/networking/tinc.nix
> @@ -366,74 +366,77 @@ in
> [...]
> +
> +      systemd.services = flip mapAttrs' cfg.networks (network: data: nameValuePair
> +        ("tinc.${network}")
> +        ({
> +          description = "Tinc Daemon - ${network}";
> +          wantedBy = [ "multi-user.target" ];
> +          path = [ data.package ];
> +          restartTriggers = mapAttrsToList (name: _: config.environment.etc."${name}".source) etcConfig;

```suggestion
          restartTriggers = mapAttrsToList (_: v: v.source) etcConfig;
```

Also consider using `reloadTriggers` on supported versions (see `ExecReload`).
