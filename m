From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/adguardhome: init
Date: Tue, 27 Apr 2021 11:20:12 +0000
Message-ID: <120568.rc621112907@nixpkgs.nixlore.dev>
In-Reply-To: <120568.rc620119095@nixpkgs.nixlore.dev>
References: <120568@nixpkgs.nixlore.dev> <120568.rc620119095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120568#discussion_r621112907
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/adguardhome.nix b/nixos/modules/services/networking/adguardhome.nix
> @@ -0,0 +1,96 @@
> [...]
> +      type = nullOr (either path (enum [ "syslog" ]));
> +      description = ''
> +        Path to log file. If null: write to stdout; if 'syslog': write to system log.
> +      '';
> +    };
> +
> +    pidFile = mkOption {
> +      default = "/run/AdGuardHome.pid";

I am not sure what the correct way is to create the directory but otherwise it isn't easily mountable in containers.
