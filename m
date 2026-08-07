From: "one-d-wide" <one-d-wide@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/i2pd: refactor with freeformed submodule (RFC42)
Date: Fri, 07 Aug 2026 19:50:37 +0000
Message-ID: <225601.rc3738385050@nixpkgs.nixlore.dev>
In-Reply-To: <225601.rc3715904606@nixpkgs.nixlore.dev>
References: <225601@nixpkgs.nixlore.dev> <225601.rc3715904606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225601#discussion_r3738385050
X-GitHub-Login: one-d-wide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/i2pd.nix b/nixos/modules/services/networking/i2pd.nix
> @@ -6,784 +6,550 @@
> [...]
> -        type = types.int;
> -        default = 0;
> +      # Server/generic tunnels
> +      serverTunnels = lib.mkOption {
>          description = ''
> -          Maximum number of open files (0 - use system default).
> +          Free-form "server" tunnels. Options are passed to `tunnels.conf`.
> +          Mnemonic: we serving some service to others.

Ah, that's actually a quote from upstream docs :)
