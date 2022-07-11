From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dmidecode: 3.2 -> 3.4
Date: Mon, 11 Jul 2022 12:45:50 +0000
Message-ID: <181036.c1180366276@nixpkgs.nixlore.dev>
In-Reply-To: <181036@nixpkgs.nixlore.dev>
References: <181036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181036#issuecomment-1180366276
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`error: a 'aarch64-linux' with features {} is required to build '/nix/store/6z1l4k6dvmql1y8jklvwm0a4i8ingy4i-builder.pl.drv', but I am a 'x86_64-linux' with features {benchmark, big-parallel, kvm, nixos-test}`

That's an issue with your remote-building setup, not with the derivation itself, AFAICT.

I didn't bother doing a full nixpkgs-review run for aarch64-linux because this derivation exposes only a binary, which is unlikely to get exercised at build time anyway. So unless the binary would have disappeared from the output no breakage would show up at build time.
