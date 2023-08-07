From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib.systems.examples: use four component triples for embedded
Date: Mon, 07 Aug 2023 10:24:05 +0000
Message-ID: <247490.c1667596771@nixpkgs.nixlore.dev>
In-Reply-To: <247490@nixpkgs.nixlore.dev>
References: <247490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247490#issuecomment-1667596771
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Changing our triples for these platforms will be awkward for anybody already using them.

How so? `lib.systems.examples` is intended as a way to use a platform abstract from the magic incantation required to assemble nixpkgs targeting it. If you have to hardcode the `config` anywhere, something is wrong somewhere would be my inclination.

> Also we need to make sure that we aren't breaking "blessed precompiled" vendor toolchains like `gcc-arm-embedded` -- we can't change their choice of triple.

It is still possible to pass a different `config`. Also `targetPrefix` and `${platform.config}-` don't have to be the same, so a precompiled toolchain should by and large still work (or could be easily adapted).

The way I see `lib.systems.examples` are *our* toolchains and we are within our rights to establish our own canonicality, we are likely one of the few able to do this well due to the amount of ground we cover. Taking vendor toolchains as a source of truth seems like a bad idea, since they are kind of bad at picking a sensible triple.
