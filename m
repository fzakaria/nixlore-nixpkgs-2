From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: feature request: fetchZip: repack option to recompress the output
Date: Sat, 16 Dec 2023 15:32:54 +0000
Message-ID: <255657.c1858844546@nixpkgs.nixlore.dev>
In-Reply-To: <255657@nixpkgs.nixlore.dev>
References: <255657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255657#issuecomment-1858844546
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep and funnily enough, I've already been subscribed to this issue here :)

> and creates the same problem with breaking the update script...

For a few days, yes, because that was quite a hotfix. But no longer as of 5766d04f9662b948abadf2b6e589c0e9e1079681 (part of #262147).

`chromium`'s `recompressTarball`, however, is incredibly inefficient.

Sure, it uses multithreaded `zstd` which is much faster than single-threaded `xz`, but there is still so much redundant and time-consuming io, which is simply not needed if we would just pipe `curl` right into `xz` and `tar --exclude` (and then back into `tar`) instead.

I might try to implement something along those lines before the end of this year (assuming I find time for it).

Though, I am not sure if it would make sense to have something like that exported globally in the `pkgs` scope.

It's quite a balancing act, deciding whether the additional compute needed it worth the storage saving.

When `chromium`'s tarball exceeded `hydra.nixos.org`'s configured `max_output_size`[^1], we could have easily increased that limit instead.

In case of `chromium`, recompressing the tarball is very much is worth the additional compute. We use the same (recompressed) tarball to build `chromium` and `ungoogled-chromium` in unstable, stable [23.11] and, until old-stable [23.05] is EOL, old-stable [23.05] as well.

Note: `xz` decompression will become noticeably faster\*, when #263446 lands in `master`.

\*it depends, because multithreading is very much opt-in in `xz`. One can only decompress an `xz` tarball multithreaded, if that tarball was compressed multithreaded.

[^1]: https://github.com/NixOS/nixos-org-configurations/blob/a24e92357a5e8e001627f2cb0f9b3476a4f4927e/delft/hydra.nix#L57
