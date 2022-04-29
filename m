From: "poita66" <poita66@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cloudflare-warp: init
Date: Fri, 29 Apr 2022 05:09:51 +0000
Message-ID: <168092.c1112881832@nixpkgs.nixlore.dev>
In-Reply-To: <168092@nixpkgs.nixlore.dev>
References: <168092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168092#issuecomment-1112881832
X-GitHub-Login: poita66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tried running warp on NixOS (using the package, not the module) and I see this a lot in the `warp-svc` output:
```
ERROR warp::firewall::linux: Failed to start firewall: Os { code: 2, kind: NotFound, message: "No such file or directory" }
```

Does this indicate that it's trying to modify iptables rules and failing? And by extension why you saw no iptables changes?

EDIT: Using strace I've found that warp-svc tries to execute `nft` (from nftables package). This should be added to the dependencies of the cloudflare-warp package
