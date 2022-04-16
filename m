From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/stdenv/linux: add powerpc64le bootstrap-files
Date: Sat, 16 Apr 2022 21:18:05 +0000
Message-ID: <168199.c1100756185@nixpkgs.nixlore.dev>
In-Reply-To: <168199@nixpkgs.nixlore.dev>
References: <168199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168199#issuecomment-1100756185
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @a-m-joseph Can you hop on Matrix and DM me?

Believe it or not I've never used Matrix; I've been kinda procrastinating waiting for the IRC bridge to be enabled.  I guess now would be a good time for me to learn Matrix, but that's probably not likely to happen in the next ten minutes...

> I need a bit of help to understand where these should go, since we already have some powerpc bootstrapping files.

There are both 32-bit and 64-bit variations of PowerPC.  In addition, the chip can operate in either big-endian or little-endian mode.  So we have:

```
powerpc
powerpcle
powerpc64
powerpc64le
```

Some people use Debian's naming scheme, where the `powerpc` has been abbreviated to `ppc`.  This should be avoided, unless `tarballs.nixos.org` is already using that naming scheme, in which case I guess we could stick with it.

In any event, this PR contains the URL where it expects to find the tarball; is there a reason why you can't make the tarball appear at that specific URL?

Thanks,
