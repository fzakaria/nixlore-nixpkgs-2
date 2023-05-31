From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tailscale module doesn't load TUN kernel module
Date: Wed, 31 May 2023 09:01:58 +0000
Message-ID: <235098.c1569788629@nixpkgs.nixlore.dev>
In-Reply-To: <235098@nixpkgs.nixlore.dev>
References: <235098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/235098#issuecomment-1569788629
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah I think we can chalk this up to `useNetworkd` which seemingly few people use with tailscale.

I'm not going to go through the nix here & work out the path taken with vs without `useNetworkd` but this seems to be where "tun" should be enabled & probably is without `useNetworkd`:
https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/tasks/network-interfaces.nix#L1362-L1363

> Note that this option is experimental, enable at your own risk.

I'm happy to leave this issue open until it's resolved & add `useNetworkd` to the title to help with SEO but IDK if we'd change much on the tailscale end. I'm not sure how desirable it is to have `tailscaled` run `modprobe` for you
