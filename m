From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Zen tweaks
Date: Wed, 24 Nov 2021 12:51:29 +0000
Message-ID: <147232.rc756034303@nixpkgs.nixlore.dev>
In-Reply-To: <147232.patch.04d312589cc8@nixpkgs.nixlore.dev>
References: <147232@nixpkgs.nixlore.dev> <147232.patch.04d312589cc8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147232#discussion_r756034303
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/cfs-zen-tweaks.nix b/nixos/modules/programs/cfs-zen-tweaks.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +  options = {
> +    programs.cfs-zen-tweaks.enable = mkEnableOption "CFS Zen Tweaks";
> +  };
> +
> +  config = mkIf cfg.enable {
> +    systemd.packages = [ pkgs.cfs-zen-tweaks ];
> +  };

```suggestion
  config = mkIf cfg.enable {
    systemd.packages = [ pkgs.cfs-zen-tweaks ];

    systemd.services.set-cfs-tweak.wantedBy = [ "multi-user.target" "suspend.target" "hibernate.target" "hybrid-sleep.target" "suspend-then-hibernate.target" ];
  };
```

https://github.com/NixOS/nixpkgs/issues/81138
