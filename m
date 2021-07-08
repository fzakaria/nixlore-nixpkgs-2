From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixUnstable: 2.4pre20210601_5985b8b -> 2.4pre20210707_02dd6bb
Date: Thu, 08 Jul 2021 06:37:19 +0000
Message-ID: <129574.c876171650@nixpkgs.nixlore.dev>
In-Reply-To: <129574@nixpkgs.nixlore.dev>
References: <129574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129574#issuecomment-876171650
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't use any ca-references, so I can't speak to those features

Now that you say it, I only have `experimental-features = nix-command flakes` in my `nix.conf`. Apart from that, the hashmismatch appeared because `bundix` gave me a hash that caused problems a few minutes later while running `nix build`. Since one of our selling points is that we can trivially instantiate & realize older Nix expressions (and this doesn't seem to be the case under all circumstances anymore), this has to be cleared up IMHO.

It currently seems as reverting https://github.com/NixOS/nix/pull/4849 on my local Nix checkout fixes the problem, so I'll file a report there later today.
