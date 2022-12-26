From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsMusl.go gccgo bootstrap
Date: Mon, 26 Dec 2022 11:17:05 +0000
Message-ID: <207681.c1365101429@nixpkgs.nixlore.dev>
In-Reply-To: <207681@nixpkgs.nixlore.dev>
References: <207681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207681#issuecomment-1365101429
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Backport patches to make the latest version build. These will appear rather quickly ...

This at least seems promising but if they don't appear we probably will "just let it break".

> Keep the latest version that can be built with gccgo around and lock pkgsMusl.go to that version.

Old versions of go are already a hassle, don't want to keep them around just for musl. Also this won't work with `buildGoModule` packages if their vendor hashes change between go versions. I wouldn't be surprised if had other breakage with `buildGoModule` as well.

> We could build gccgo 12 -> go 1.20 -> go 1.22. And I doubt that gccgo will fall behind by more than 4 versions

Same again, don't want to keep old versions around.

> Switch back to some other bootstrap option, like back to the upstream binaries (they can be used for musl with gcompat if needed)

I'd suggest looking into this as an fallback in case the backport patches don't work out for whatever reason.
