From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/adguard-dnsproxy: init
Date: Sat, 08 Jan 2022 02:43:48 +0000
Message-ID: <153799.c1007871732@nixpkgs.nixlore.dev>
In-Reply-To: <153799@nixpkgs.nixlore.dev>
References: <153799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153799#issuecomment-1007871732
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `dnscrypt-proxy2` and `dnsproxy` are already both packages, so I don't think adding a module of the same name can cause any additional confusion, at least. Personally I think it is more confusing to have the module associated with the `dnsproxy` package have a different name.

I have a tendency to be persistent so I ought to make my point:

Here's what I think a user would do: (and the cycle I have repeated many times before)
- You are looking to solve your DNS proxying problem
- You [DDG](https://duck.com) for something like "dns proxy site:github.com" 
- You find [AdguardTeam/dnsproxy](https://github.com/AdguardTeam/dnsproxy) (just like I did!)
- You search in the NixOS manpage or [website](https://search.nixos.org/options) to see if it's there
- You find a `dnsproxy` and a `dnscrypt-proxy2` and it is unclear.
  + Alternatively, you find a `adguard-dnsproxy`. Now it's clear it's what you want.
  
Although there is the one downside where the "adguard" name implies adblocking but the `enable` option description should clear that up relatively quickly for our theoretical user. I also get your semantics (NixOS module name == package name sure does feel nice) but I don't think they're worth the UX decrease.
