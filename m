From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/wg-quick: use nftables if enabled
Date: Mon, 26 Dec 2022 11:41:46 +0000
Message-ID: <195945.c1365113235@nixpkgs.nixlore.dev>
In-Reply-To: <195945@nixpkgs.nixlore.dev>
References: <195945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195945#issuecomment-1365113235
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That worked, thanks.

@ofborg build nixosTests.wireguard

-------------------

> And I think we should replace iptables at
> 
> https://github.com/NixOS/nixpkgs/blob/366683965efdd171880c6c4bb15ba19a60ed9966/pkgs/tools/networking/wireguard-tools/default.nix#L42

`wg-quick`'s actual choice of firewall to use is based on whether `nft` is in PATH, so it is not influenced by the `iptables` there, so this is not strictly needed. There are a few things we could do though:

- move `iptables` to `--suffix` so that the version of iptables specified by `config.networking.firewall.package` takes precedence
- remove `iptables` altogether to signify that the package relies on an explicit choice of firewall backend in the environment
