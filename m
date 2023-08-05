From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] file: 5.44 -> 5.45
Date: Sat, 05 Aug 2023 08:09:02 +0000
Message-ID: <247040.rc1284996589@nixpkgs.nixlore.dev>
In-Reply-To: <247040.rc1284503206@nixpkgs.nixlore.dev>
References: <247040@nixpkgs.nixlore.dev> <247040.rc1284503206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247040#discussion_r1284996589
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/file/default.nix b/pkgs/tools/misc/file/default.nix
> @@ -7,31 +7,24 @@
> [...]
> -    # Backport fix for --uncompress always detecting contents as "empty"
> -    (fetchurl {
> -      url = "https://gitweb.gentoo.org/repo/gentoo.git/plain/sys-apps/file/files/file-5.44-decompress-empty.patch?h=dfc57da515a2aaf085bea68267cc727f1bfaa691";
> -      hash = "sha256-fUzRQAlLWczBmR5iA1Gk66mHjP40MJcMdgCtm2+u1SQ=";
> -    })
> +    # Upstream patch to fix 32-bit tests.
> +    # WIll be included in 5.46+ releases.
> +    ./32-bit-time_t.patch

> Interesting.. Any idea why is that?

Good question. I would guess that long-tern stability is not their priority (just like `git diff` or `patch` slightly change their output from release to release).

> What about https://github.com/file/file/commit/218fdf813fd5ccecbb8887a1b62509cd1c6dd3a1.diff ? Seems without metadata to me.

Yeah, those look better. It still has a chance break in future around `index 2e0494d2f..78f574ea1 100644` and use more than 9 digits of abbreviation. I guess digit count is dynamically increasing with repository's commit count.

For example `linux` uses 14-digit abbreviation right now: https://github.com/torvalds/linux/commit/024ff300db33968c133435a146d51ac22db27374.diff
`index 1fbda2f94184e3..b21335e6a210e6 100644`

And `gcc` uses 12 digits: https://github.com/gcc-mirror/gcc/commit/5b42ee2cded7c2173ea0e9f9e08dd1d9b226ed3e.diff `index 181df09e5879..67ac03558b6a 100644`
