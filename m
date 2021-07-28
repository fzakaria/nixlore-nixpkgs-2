From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes.addons.dns: make corefile configurable
Date: Wed, 28 Jul 2021 18:58:14 +0000
Message-ID: <128886.rc678573555@nixpkgs.nixlore.dev>
In-Reply-To: <128886.rc677535277@nixpkgs.nixlore.dev>
References: <128886@nixpkgs.nixlore.dev> <128886.rc677535277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128886#discussion_r678573555
X-GitHub-Login: scvalex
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

It doesn't seem to make any difference and the tests pass in both cases.  I also tried `''` strings in my live deployment and that worked as well.

I changed this PR to use `''` since that seems to be the common choice for config files and it removes some unnecessary indentation in the resulting file.
