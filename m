From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _1password-gui: Fix aarch64 source hash
Date: Thu, 06 Oct 2022 08:30:18 +0000
Message-ID: <194611.c1269579933@nixpkgs.nixlore.dev>
In-Reply-To: <194611@nixpkgs.nixlore.dev>
References: <194611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194611#issuecomment-1269579933
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like the old hash is wrong because the author used `nix-prefetch-url --unpack` to fetch the hash, and since [`fetchurl` is not `fetchzip`](https://nixos.org/manual/nixpkgs/unstable/#fetchurl), `--unpack` doesn't seem needed.

I can change the commit message when squash merging.
