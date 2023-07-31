From: "n0emis" <n0emis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] netbox: 3.5.6 -> 3.5.7 + migration fixes + upgrade NixOS test
Date: Mon, 31 Jul 2023 14:12:25 +0000
Message-ID: <246354.rc1279359378@nixpkgs.nixlore.dev>
In-Reply-To: <246354.patch.d1b0a9543db7@nixpkgs.nixlore.dev>
References: <246354@nixpkgs.nixlore.dev> <246354.patch.d1b0a9543db7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246354#discussion_r1279359378
X-GitHub-Login: n0emis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/netbox.nix b/nixos/modules/services/web-apps/netbox.nix
> @@ -264,40 +264,40 @@ in {
> [...]
>          wants = [ "network-online.target" ];
>  
> +        environment.PYTHONPATH = pkg.pythonPath;
> +
>          preStart = ''
> +          # On the first run, or on upgrade / downgrade, run migrations and related.
> +          # This mostly correspond to upstream NetBox's 'upgrade.sh' script.
> +          versionFile="/var/lib/netbox/version"

Please use `cfg.dataDir here`
