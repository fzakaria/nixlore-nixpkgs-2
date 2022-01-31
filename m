From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/i2pd: get rid of unnecessary shell script
Date: Mon, 31 Jan 2022 16:54:41 +0000
Message-ID: <156706.rc795870119@nixpkgs.nixlore.dev>
In-Reply-To: <156706.patch.fd6d59f2edf7@nixpkgs.nixlore.dev>
References: <156706@nixpkgs.nixlore.dev> <156706.patch.fd6d59f2edf7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156706#discussion_r795870119
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/i2pd.nix b/nixos/modules/services/networking/i2pd.nix
> @@ -222,14 +222,12 @@ let
> [...]
> -    exec ${cfg.package}/bin/i2pd \
> -      ${if cfg.address == null then "" else "--host="+cfg.address} \
> -      --service \
> -      --conf=${i2pdConf} \
> -      --tunconf=${tunnelConf}
> -  '';
> +  i2pdFlags = toString [
> +    (optionalString (cfg.address != null) ("--host=" + cfg.address))

Since we already have a list, it would be better to use `[...] ++ lib.optionals <condition> [...]` to avoid an empty element in the list.
