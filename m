From: "one-d-wide" <one-d-wide@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/i2pd: refactor with freeformed submodule (RFC42)
Date: Fri, 07 Aug 2026 19:52:59 +0000
Message-ID: <225601.rc3738396217@nixpkgs.nixlore.dev>
In-Reply-To: <225601.rc3715309763@nixpkgs.nixlore.dev>
References: <225601@nixpkgs.nixlore.dev> <225601.rc3715309763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225601#discussion_r3738396217
X-GitHub-Login: one-d-wide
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

Ok. The module system itself gives a useful error if it can't merge the values, even pointing out the right source files.

IIUC, the i2pd cli args are basicaly already dupplicating what you can set from, except for --conf and --datadir. And ff you really want to override these to, I guess you may just mkForce the ExecStart at this point.

Although I'm not opposed to something like extraArgs or extraConfig, in case someone already has a raw config file and doesn't want to spend much time rewriting it the nix way.
