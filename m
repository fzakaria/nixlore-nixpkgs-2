From: "richousrick" <richousrick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Invalid nftables configuration flushes rulesets.
Date: Wed, 21 Dec 2022 18:21:54 +0000
Message-ID: <207058.c1361820982@nixpkgs.nixlore.dev>
In-Reply-To: <207058@nixpkgs.nixlore.dev>
References: <207058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207058#issuecomment-1361820982
X-GitHub-Login: richousrick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Izorkin Both reference the same file which looks like you said. 

But applying the system (without restarting) after a change to the ruleset file does not seem to trigger the nftables service to restart.

I noticed that if I make a change to `nftables.ruleset`, and apply the system (Using `nixos-rebuild switch` ) I get an additional line output `reloading the following units: nftables.service`.

However if I make a change to the rulset file (and dont change the `nftables.rulesetFile` variable) applying does not lead to this line being output.
