From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: meson bug: initrd currently doesn't build, blocking channels
Date: Tue, 11 Aug 2020 13:15:15 +0000
Message-ID: <95163.c671940014@nixpkgs.nixlore.dev>
In-Reply-To: <95163@nixpkgs.nixlore.dev>
References: <95163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95163#issuecomment-671940014
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ugh, I forgot the old `fix-rpath.patch` was serving two purposes:

1. Prevent Meson from removing paths added to rpath through `NIX_LDFLAGS`.
2. Clear the rpath after Meson shrinks it – Meson [intentionally](https://github.com/mesonbuild/meson/blob/f2890cbf9746ed76b113d32dffebdc9ade202a59/mesonbuild/scripts/depfixer.py#L328-L341) keeps the rest of the longer old rpath.

The new patch only handles the first purpose, we need to re-add:

https://github.com/NixOS/nixpkgs/commit/d8ac41f86394365f8319d8b37fd25e6a7ba7d904#diff-4515662399150972fd68dc36a6ef559bL50-L53
