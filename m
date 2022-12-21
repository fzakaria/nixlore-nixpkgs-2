From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Invalid nftables configuration flushes rulesets.
Date: Wed, 21 Dec 2022 09:18:23 +0000
Message-ID: <207058.c1361054808@nixpkgs.nixlore.dev>
In-Reply-To: <207058@nixpkgs.nixlore.dev>
References: <207058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207058#issuecomment-1361054808
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What script did generated in `ExecReload` and `ExecStart`?
Should be like this:
```
cat /nix/store/iy6favanxwy8m141fcvbs1kvr1yk7286-nftables-rules
```
```
#! /nix/store/42bkki7pnmd9x94bhi5dwlacyq8w7p56-nftables-1.0.5/bin/nft -f
flush ruleset
include "/nix/store/ph2jwddg39j76k7vzndf1hq5vigbhq6g-nftables-rules"
```

Before applying any rule changes, all previous ones are automatically flushed.
