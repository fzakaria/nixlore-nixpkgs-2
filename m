From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/i2pd: refactor with freeformed submodule (RFC42)
Date: Mon, 26 Jan 2026 23:09:14 +0000
Message-ID: <225601.rc2729620691@nixpkgs.nixlore.dev>
In-Reply-To: <225601.patch.42ddd277fbe4@nixpkgs.nixlore.dev>
References: <225601@nixpkgs.nixlore.dev> <225601.patch.42ddd277fbe4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225601#discussion_r2729620691
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/i2pd.nix b/nixos/modules/services/networking/i2pd.nix
> @@ -395,32 +390,24 @@ in
> [...]
>        systemd.services.i2pd = {
>          description = "Minimal I2P router";
>          after = [ "network.target" ];
>          wantedBy = [ "multi-user.target" ];
>          serviceConfig = {
> -          User = "i2pd";
> -          WorkingDirectory = cfg.config.datadir;
> +          User = "i2pd-dyn";

Are you sure the name of the user has to be changed?
