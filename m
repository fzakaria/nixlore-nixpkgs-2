From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/tayga: init
Date: Thu, 13 Oct 2022 00:25:13 +0000
Message-ID: <195735.rc994002254@nixpkgs.nixlore.dev>
In-Reply-To: <195735.patch.16b789287654@nixpkgs.nixlore.dev>
References: <195735@nixpkgs.nixlore.dev> <195735.patch.16b789287654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195735#discussion_r994002254
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tayga.nix b/nixos/modules/services/networking/tayga.nix
> @@ -0,0 +1,162 @@
> [...]
> +  '';
> +
> +  makeRouteCommands = oper: ''
> +    ip addr ${oper} ${cfg.ipv4.router.address} dev ${cfg.tunDevice}
> +    ip route ${oper} ${strAddr cfg.ipv4.pool} dev ${cfg.tunDevice}
> +    ip addr ${oper} ${cfg.ipv6.router.address} dev ${cfg.tunDevice}
> +    ip route ${oper} ${strAddr cfg.ipv6.pool} dev ${cfg.tunDevice}
> +  '';

Could we use `networking` options to implement this instead of ad-hoc iproute2 command?
