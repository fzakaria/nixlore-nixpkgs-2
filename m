From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/consul: fix package reference in service `$PATH`, use `lib.getExe`
Date: Fri, 21 Apr 2023 01:48:36 +0000
Message-ID: <225829.rc1173228134@nixpkgs.nixlore.dev>
In-Reply-To: <225829.rc1173157967@nixpkgs.nixlore.dev>
References: <225829@nixpkgs.nixlore.dev> <225829.rc1173157967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225829#discussion_r1173228134
X-GitHub-Login: emilylange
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

`grep` is in the path by default, yes.
`gnugrep` seems to be listed in consul's service definition since it's addition to nixpkgs in #4280 (2014).
Removed the reference as requested.

As for why I chose to drop the `with pkgs;`:
I saw that in another PR review to make it more clear where the var is coming from, a few weeks ago.

Undid that as well, as requested.
