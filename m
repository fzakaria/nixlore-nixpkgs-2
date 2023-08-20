From: "justinas" <justinas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miniupnpd-nftables: init at 2.3.3
Date: Sun, 20 Aug 2023 21:12:02 +0000
Message-ID: <239028.c1685398273@nixpkgs.nixlore.dev>
In-Reply-To: <239028@nixpkgs.nixlore.dev>
References: <239028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239028#issuecomment-1685398273
X-GitHub-Login: justinas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps my WIP will help. https://github.com/justinas/nixpkgs/commit/68ad106b675492092d32744511a2cf41220edc9e

I chose a different approach and decided to forgo the table initialization scripts that are bundled with miniupnpd. In my eyes, these are problematic in conjunction with nftables-based NixOS firewall, since when you have chains for the same hook in different tables:
> The ordering in the example will be undefined, but both chains will be traversed (unless for example the packet gets dropped in the first chain seen). https://unix.stackexchange.com/questions/607358/packet-processing-order-in-nftables

Instead, I reuse the `nixos-fw` table, and add miniupnpd chains there. Mostly I was waiting for https://github.com/NixOS/nixpkgs/pull/207758 to merge first, so we can declare this chain declaratively as well as make miniupnpd compatible with `filterForward`.
