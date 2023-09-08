From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] NixOS `networking.nat`: only port-forward traffic destined for externalIP
Date: Fri, 08 Sep 2023 23:52:42 +0000
Message-ID: <254025.rc1320430116@nixpkgs.nixlore.dev>
In-Reply-To: <254025@nixpkgs.nixlore.dev>
References: <254025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254025#discussion_r1320430116
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nat-iptables.nix b/nixos/modules/services/networking/nat-iptables.nix
> @@ -60,6 +60,7 @@ let
>      ${concatMapStrings (fwd: ''
>        ${iptables} -w -t nat -A nixos-nat-pre \
>          -i ${toString cfg.externalInterface} -p ${fwd.proto} \
> +        ${optionalString (cfg.externalIP != null) "-d ${cfg.externalIP}"} \

does this require a change in nat-nftables.nix aswell?
