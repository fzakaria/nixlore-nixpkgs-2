From: "lunik1" <lunik1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/inadyn: init
Date: Sat, 16 Mar 2024 20:53:44 +0000
Message-ID: <260962.c2002128372@nixpkgs.nixlore.dev>
In-Reply-To: <260962@nixpkgs.nixlore.dev>
References: <260962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260962#issuecomment-2002128372
X-GitHub-Login: lunik1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi. I've used this now for my own IPv4 and IPv6 configuration, and I've a few remarks I wanna add.

Thanks for the feedback!

> In summary the issues I ran into were:
> 
>     * `AF_NETLINK` missing from service (useful for IPv6 through `ip` command)

Noted, I will add it in my next push!

>     * debug log is still enabled producing long logs in relative short amount of time

I kind of agree, but on the other hand inadyn logs too little with debug logging disabled imo. This is the full output for running inadyn  with the standard logging level and it discovering on ip change is needed:
```
inadyn[2110999]: In-a-dyn version 2.12.0 -- Dynamic DNS update client.
```

>     * in order to hide the secret I needed to use `configFile`, as `DynamicUser` is set, defeating the purpose of using the nix language

Does [this](https://github.com/NixOS/nixpkgs/pull/260962#discussion_r1359371993) approach not work? You would use something like sops-nix to manage `auth.txt`. Agree with SuperSandro it could be better telegraphed.
