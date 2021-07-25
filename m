From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/litestream: init
Date: Sun, 25 Jul 2021 11:47:12 +0000
Message-ID: <129468.rc676133066@nixpkgs.nixlore.dev>
In-Reply-To: <129468.patch.1dcfd1e3298d@nixpkgs.nixlore.dev>
References: <129468@nixpkgs.nixlore.dev> <129468.patch.1dcfd1e3298d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129468#discussion_r676133066
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/litestream/default.nix b/nixos/modules/services/network-filesystems/litestream/default.nix
> @@ -0,0 +1,99 @@
> [...]
> +        ExecStart = "${cfg.package}/bin/litestream replicate";
> +        Restart = "always";
> +        User = "litestream";
> +      };
> +    };
> +
> +    users.users.litestream = {
> +      uid = config.ids.uids.litestream;

You shouldn't set the `uid` unless absolutely necessary. Instead you should use `isSystemUser = true;`. See https://github.com/NixOS/rfcs/blob/master/rfcs/0052-dynamic-ids.md for further details.
