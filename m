From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pkg-config: fixes for prefixed pkg-config
Date: Sun, 12 Jun 2022 12:49:06 +0000
Message-ID: <176952.c1153155857@nixpkgs.nixlore.dev>
In-Reply-To: <176952@nixpkgs.nixlore.dev>
References: <176952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176952#issuecomment-1153155857
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is useful to ensure that any new packages will already think about pkg-config needing to be a prefixed one, leading to less packages or package updates that need patching for cross-compilation. It also makes the difference between 'normal' and 'cross' a bit less, which I think is good to support the usecases better.

I also plan to do this for the (c/c++) compiler (where the benefit of doing this seems quite obvious, an application using `gcc` as compiler won't work on darwin, since it uses `clang`, while forcing the packager to think about setting CC properly during packaging will benefit darwin users).

Also, we cannot _remove_ the prefix when cross-compiling, because we otherwise get a clash in the PATH for the tool names.

But, I think this needs some consideration indeed, and there's definitely packages out there that don't do the right thing with pkg-config. So some fixes here and there are inevitable if we push this through. I'm aware that cross-compilation may be a niche here (and everywhere), but I'd really love if we set good defaults to automatically improve the cross-compilation story rather than having a gap between normal compilation and cross-compilation. I think it'd be really valuable if nixpkgs was the go-to repo for cross-compilation.

If there's opposition to doing this, I'll just merge all the fixes without the change, since the fixes will improve the story for cross-compilation.
