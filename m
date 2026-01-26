From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/i2pd: refactor with freeformed submodule (RFC42)
Date: Mon, 26 Jan 2026 23:03:04 +0000
Message-ID: <225601.rc2729607102@nixpkgs.nixlore.dev>
In-Reply-To: <225601.patch.42ddd277fbe4@nixpkgs.nixlore.dev>
References: <225601@nixpkgs.nixlore.dev> <225601.patch.42ddd277fbe4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225601#discussion_r2729607102
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/i2pd.nix b/nixos/modules/services/networking/i2pd.nix
> @@ -7,783 +7,452 @@
> [...]
> -              config = {
> -                name = mkDefault name;
> +      # Client tunnels
> +      clientTunnels = mkOption {
> +        description = ''
> +          Free-form "client" tunnels. Options are passed to `tunnels.conf`.
> +          Mnemonic: we connect to someone as a client.
> +          See `https://i2pd.readthedocs.io/en/latest/user-guide/tunnels/#client-tunnels`

Have you checked how the docs are generated with this? I think using `<...>` makes the URL clickable. Same for the above server config.
