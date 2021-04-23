From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/unifi-video module and supporting packages
Date: Fri, 23 Apr 2021 05:01:41 +0000
Message-ID: <120297.rc618938867@nixpkgs.nixlore.dev>
In-Reply-To: <120297.patch.b562ae6c319a@nixpkgs.nixlore.dev>
References: <120297@nixpkgs.nixlore.dev> <120297.patch.b562ae6c319a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120297#discussion_r618938867
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/video/unifi-video.nix b/nixos/modules/services/video/unifi-video.nix
> @@ -0,0 +1,326 @@
> [...]
> +      wantedBy = [ "multi-user.target" ];
> +      after = [ "network.target" ] ++ systemdMountPoints;
> +      partOf = systemdMountPoints;
> +      bindsTo = systemdMountPoints;
> +      unitConfig.RequiresMountsFor = stateDir;
> +      # Make sure package upgrades trigger a service restart
> +      restartTriggers = [ cfg.unifiVideoPackage cfg.mongodbPackage ];
> +      path = [ pkgs.gawk pkgs.coreutils pkgs.busybox pkgs.which pkgs.jre8 pkgs.lsb-release pkgs.libcap pkgs.utillinux ];

```suggestion
      path = with pkgs; [ gawk coreutils busybox which jre8 lsb-release libcap util-linux ];
```
