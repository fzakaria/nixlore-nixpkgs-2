From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafana-mimir: fix package name in module
Date: Tue, 07 Jun 2022 07:36:18 +0000
Message-ID: <176635.rc890865129@nixpkgs.nixlore.dev>
In-Reply-To: <176635.patch.f5ef819e24c4@nixpkgs.nixlore.dev>
References: <176635@nixpkgs.nixlore.dev> <176635.patch.f5ef819e24c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176635#discussion_r890865129
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/mimir.nix b/nixos/modules/services/monitoring/mimir.nix
> @@ -29,7 +29,7 @@ in {
>  
>    config = mkIf cfg.enable {
>      # for mimirtool
> -    environment.systemPackages = [ pkgs.mimir ];
> +    environment.systemPackages = [ pkgs.grafana-mimir ];

I think that's because the module was referencing pname directly, see https://github.com/NixOS/nixpkgs/blob/d32a2bf207f41506cbcc86f69e057a47b8a83456/pkgs/servers/monitoring/mimir/default.nix#L3

And in top level is `grafana-mimir` (see pkgs/top-level/all-packages.nix - Line 21795 - Commit cb26845685076ac02be9b9972a712d500fec9384).

Wouldn't it be better to match the package name everywhere?
