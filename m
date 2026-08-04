From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/i2pd: refactor with freeformed submodule (RFC42)
Date: Tue, 04 Aug 2026 18:50:43 +0000
Message-ID: <225601.rc3715309763@nixpkgs.nixlore.dev>
In-Reply-To: <225601.patch.42ddd277fbe4@nixpkgs.nixlore.dev>
References: <225601@nixpkgs.nixlore.dev> <225601.patch.42ddd277fbe4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225601#discussion_r3715309763
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/i2pd.nix b/nixos/modules/services/networking/i2pd.nix
> @@ -6,784 +6,550 @@
> [...]
> +      (prohibit "config.log")
> +      (prohibit "config.logfile")
> +      (prohibit "config.datadir")
> +      (prohibit "config.daemon")
> +      (prohibit "config.service")
> +      (rename "inTunnels" "serverTunnels")
> +      (rename "outTunnels" "clientTunnels")
> +    ];

Every now and then, I stumble upon modules that I need to hack around as a temporary measure due to some oversight in the module. Being able to hack around the module usually means using `lib.mkForce` on certain settings to override their corresponding configuration made by the module. In the current module system, assertions can't easily be disabled, so these `prohibit` declarations are unreasonably hard to hack around from downstream users.

While it is nice to give the user a human readable message that they shouldn't be doing this, I also think it would be better to just set these attributes in the `config`. When doing so, overriding these options requires `lib.mkForce` as the "Yes, I know what I'm doing"-confirmation, and we don't completely block the user from overriding the module if they really need or want to.

I suppose you would have to move some of the CLI args to be set via `config.services.i2pd.settings`.
