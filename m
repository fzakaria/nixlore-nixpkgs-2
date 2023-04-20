From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/consul: fix package reference in service `$PATH`, use `lib.getExe`
Date: Thu, 20 Apr 2023 22:54:15 +0000
Message-ID: <225829.rc1173157967@nixpkgs.nixlore.dev>
In-Reply-To: <225829.patch.6ad64af778b6@nixpkgs.nixlore.dev>
References: <225829@nixpkgs.nixlore.dev> <225829.patch.6ad64af778b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225829#discussion_r1173157967
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/consul.nix b/nixos/modules/services/networking/consul.nix
> @@ -199,18 +199,18 @@ in
> [...]
>            TimeoutStartSec = "infinity";
>          } // (optionalAttrs (cfg.leaveOnStop) {
> -          ExecStop = "${cfg.package}/bin/consul leave";
> +          ExecStop = "${lib.getExe cfg.package} leave";
>          });
>  
> -        path = with pkgs; [ iproute2 gnugrep gawk consul ];
> +        path = [ pkgs.iproute2 pkgs.gnugrep pkgs.gawk cfg.package ];

```suggestion
        path = with pkgs; [ iproute2 gnugrep gawk cfg.package ];
```
we don't need to repeat that. Also isn't grep already in PATH by default?
