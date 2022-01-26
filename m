From: "m-bdf" <m-bdf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: fix error output
Date: Wed, 26 Jan 2022 02:35:31 +0000
Message-ID: <155054.c1021806207@nixpkgs.nixlore.dev>
In-Reply-To: <155054@nixpkgs.nixlore.dev>
References: <155054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155054#issuecomment-1021806207
X-GitHub-Login: m-bdf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't work as expected, `gen` is a 3-element tuple so `.format(*gen, e)` will expand to `.format(gen[0], gen[1], gen[2], e)`. A simple fix would be to either remove the unpack operator (`*`) so that the full tuple is printed as-is (ugly), or use `gen[0]` to print only the profile name (cryptic).

That said, the best option is probably to make `SystemIdentifier` a `NamedTuple`, which will allow us to use `gen.profile`, `gen.generation` and `gen.specialisation` instead of `gen[0]`, `gen[1]` and `gen[2]` respectively. This is exactly the change made by d6354030fa3542a6d604c3206b731f666be36485, proposed in #156798.
