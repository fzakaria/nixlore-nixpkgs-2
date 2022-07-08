From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: ignore tailscale link when using networkd
Date: Fri, 08 Jul 2022 17:59:32 +0000
Message-ID: <178483.c1179238459@nixpkgs.nixlore.dev>
In-Reply-To: <178483@nixpkgs.nixlore.dev>
References: <178483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178483#issuecomment-1179238459
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was using `systemd.network.networks` with tailscale to set `dns` for some work `domains`. Not anymore :cry: 

[This update broke my workflow!](https://xkcd.com/1172/) (I think).

I'm not 100% sure yet, but I think having this new `50-tailscale` prevent me from adding another network matching the same name.

It seems I need to do `"50-tailscale" = pkgs.lib.mkForce {`
