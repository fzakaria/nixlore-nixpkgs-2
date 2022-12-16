From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zfs_exporter: init
Date: Fri, 16 Dec 2022 23:59:49 +0000
Message-ID: <186777.rc1051247442@nixpkgs.nixlore.dev>
In-Reply-To: <186777.patch.bea681b54991@nixpkgs.nixlore.dev>
References: <186777@nixpkgs.nixlore.dev> <186777.patch.bea681b54991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186777#discussion_r1051247442
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/zfs.nix b/nixos/modules/services/monitoring/prometheus/exporters/zfs.nix
> @@ -0,0 +1,48 @@
> [...]
> +      '';
> +    };
> +  };
> +  serviceOpts = {
> +    path = [ pkgs.zfs ]; # NOTE: the exporter shells out to `zpool`
> +
> +    serviceConfig = {
> +      DynamicUser = false;

So the ZFS exporter run as root right? Can't this be weakened?
