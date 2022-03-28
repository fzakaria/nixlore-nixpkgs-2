From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nftables module: absorb into firewall module, rename ruleset options
Date: Mon, 28 Mar 2022 10:05:18 +0000
Message-ID: <161428.c1080453141@nixpkgs.nixlore.dev>
In-Reply-To: <161428@nixpkgs.nixlore.dev>
References: <161428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/161428#issuecomment-1080453141
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't put any time into this so far. 21.11 moved to using the nftables kernel infrastructure under the hood, by switching to use `iptables-nft` instead of `iptables`. Please see https://github.com/NixOS/nixpkgs/pull/163454/files#diff-1404042f506a34c18654c39bdd712238b5da2cd65493f5cde0a191ca7968a18eR35.

This means, the `nft` NixOS module currently kinda clashes with the `firewall` one, and everything else installing rules via `nft` commands or `iptables` commands.
