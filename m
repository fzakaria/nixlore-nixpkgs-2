From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/i2pd: get rid of unnecessary shell script
Date: Mon, 31 Jan 2022 16:51:43 +0000
Message-ID: <156706.rc795867283@nixpkgs.nixlore.dev>
In-Reply-To: <156706.patch.fd6d59f2edf7@nixpkgs.nixlore.dev>
References: <156706@nixpkgs.nixlore.dev> <156706.patch.fd6d59f2edf7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156706#discussion_r795867283
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/i2pd.nix b/nixos/modules/services/networking/i2pd.nix
> @@ -222,14 +222,12 @@ let
> [...]
> -    #!/bin/sh
> -    exec ${cfg.package}/bin/i2pd \
> -      ${if cfg.address == null then "" else "--host="+cfg.address} \
> -      --service \
> -      --conf=${i2pdConf} \
> -      --tunconf=${tunnelConf}
> -  '';
> +  i2pdFlags = toString [

```suggestion
  i2pdFlags = concatStringsSep " " [
```

I think it is better not to rely on the exact way in which `toString` formats a list.
