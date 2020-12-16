From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kernel: Switch to ZSTD compression & manual-config.nix improvements
Date: Wed, 16 Dec 2020 11:07:52 +0000
Message-ID: <105777.c746115602@nixpkgs.nixlore.dev>
In-Reply-To: <105777@nixpkgs.nixlore.dev>
References: <105777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105777#issuecomment-746115602
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My initrd is ~35MiB. According to FB's benchmark, that would take ~22ms to decompress with zstd and ~8ms with lz4.

If you have a config where 14ms would be a significant part of the boot process, I'd love to see it.

>You're always free to change the `boot.initrd.compression` setting for your own setup

Actually, I don't think you are; that's an internal option. I don't see much reason for it should stay one though.

> `-T` defaults to 1.

Last time I checked, it was supposed to default to `-T$(nproc)`.

> We could set it to `-T$NIX_BUILD_CORES` but I'm not sure if it's worth it, given the small filesize / compression time.

I did test to manually set it to `-T12` and an insanely high level to have an observable compression time but it still only used one core. I don't think it'd be worth bothering either though.
