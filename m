From: "NeverBehave" <NeverBehave@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/haproxy: check conf on build
Date: Sat, 16 Jan 2021 23:21:38 +0000
Message-ID: <109250.rc559051891@nixpkgs.nixlore.dev>
In-Reply-To: <109250.rc559011389@nixpkgs.nixlore.dev>
References: <109250@nixpkgs.nixlore.dev> <109250.rc559011389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109250#discussion_r559051891
X-GitHub-Login: NeverBehave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/haproxy.nix b/nixos/modules/services/networking/haproxy.nix
> @@ -3,12 +3,15 @@
> [...]
>      global
>        # needed for hot-reload to work without dropping packets in multi-worker mode
>        stats socket /run/haproxy/haproxy.sock mode 600 expose-fd listeners level user
> -
> -    ${cfg.config}
> +
> +    EOF
> +    echo "$CONFIG" >> $out

Wanna separate the hard coded config with the user config, but yeah I think they could go together in the same doc part.
