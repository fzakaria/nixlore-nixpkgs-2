From: "tyalie" <tyalie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/inadyn: init
Date: Fri, 15 Mar 2024 02:05:21 +0000
Message-ID: <260962.c1998815016@nixpkgs.nixlore.dev>
In-Reply-To: <260962@nixpkgs.nixlore.dev>
References: <260962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260962#issuecomment-1998815016
X-GitHub-Login: tyalie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi. I've used this now for my own IPv4 and IPv6 configuration, and I've a few remarks I wanna add.

In summary the issues I ran into were:
- `AF_NETLINK` missing from service (useful for IPv6 through `ip` command)
- debug log is still enabled producing long logs in relative short amount of time
- in order to hide the secret I needed to use `configFile`, as `DynamicUser` is set, defeating the purpose of using the nix language
