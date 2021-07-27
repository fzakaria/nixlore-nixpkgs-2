From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes.addons.dns: make corefile configurable
Date: Tue, 27 Jul 2021 14:58:00 +0000
Message-ID: <128886.rc677535277@nixpkgs.nixlore.dev>
In-Reply-To: <128886.patch.ed62c1c66318@nixpkgs.nixlore.dev>
References: <128886@nixpkgs.nixlore.dev> <128886.patch.ed62c1c66318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128886#discussion_r677535277
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/kubernetes/addons/dns.nix b/nixos/modules/services/cluster/kubernetes/addons/dns.nix
> @@ -151,20 +190,7 @@ in {
> [...]
> -            }
> -            prometheus :${toString ports.metrics}
> -            forward . /etc/resolv.conf
> -            cache 30
> -            loop
> -            reload
> -            loadbalance
> -          }";

Do you happen to know why the old (and thus the new) config didn't use mutli-line `''` strings?
