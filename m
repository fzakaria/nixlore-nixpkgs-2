From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Segmentation fault in update-desktop-database
Date: Mon, 18 Sep 2023 20:57:30 +0000
Message-ID: <255953.c1724403933@nixpkgs.nixlore.dev>
In-Reply-To: <255953@nixpkgs.nixlore.dev>
References: <255953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255953#issuecomment-1724403933
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`$ nix build .#nixosConfigurations.testutil.config.system.build.toplevel` also works for me.

> Sep 18 16:02:49 blank kernel: update-desktop-[2367595]: segfault at 0 ip 00007ffff7ecd001 sp 00007fffffff7290 error 6 in libglib-2.0.so.0.7600.4[7ffff7e9c000+97000] likely on CPU 16 (core 4, socket 0)
> Sep 18 16:02:49 blank kernel: Code: 48 89 ef e8 11 fe ff ff 48 85 db 75 ec 48 8b 7d 08 48 85 ff 74 0d e8 9e 7b ff ff 48 c7 45 08 00 00 00 00 48 83 7d 00 00 74 00 <00> 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00

Sequence of zeroes looks suspicious. `+97000` (or `00007ffff7ecd001`)  is probably exacly a page start. Might be truncated file on disk or corrupted page cache?

+1 for running `$ nix-store --verify --check-contents` at least for `glib` or at least rebooting and checking if it still happens.
