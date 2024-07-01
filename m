From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Add rutorrent service
Date: Mon, 01 Jul 2024 11:11:41 +0000
Message-ID: <216713.rc1660881439@nixpkgs.nixlore.dev>
In-Reply-To: <216713.rc1660866505@nixpkgs.nixlore.dev>
References: <216713@nixpkgs.nixlore.dev> <216713.rc1660866505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216713#discussion_r1660881439
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/rtorrent.nix b/nixos/modules/services/torrent/rtorrent.nix
> @@ -180,7 +188,7 @@ in {
>  
>        # XMLRPC
>        scgi_local = (cfg.rpcsock)
> -      schedule = scgi_group,0,0,"execute.nothrow=chown,\":rtorrent\",(cfg.rpcsock)"
> +      schedule = scgi_group,0,0,"execute.nothrow=chown,\":${cfg.rpcGroup}\",(cfg.rpcsock)"

If we do want to keep this separate `rpcGroup` option though, please set the `default = cfg.group` since this is a saner value.
