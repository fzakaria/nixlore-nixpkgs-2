From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: aarch64-linux: gcc9 -> gcc11
Date: Mon, 16 Jan 2023 08:10:48 +0000
Message-ID: <211007.c1383637589@nixpkgs.nixlore.dev>
In-Reply-To: <211007@nixpkgs.nixlore.dev>
References: <211007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211007#issuecomment-1383637589
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The fix came from #209055.

Unfortunately it's a no-op change as long as we we use `bootstrap -> binutils -> glibc -> binutils` bootstrap sequence (here `glibc` still embeds `libgcc_s.so.1` from `bootstrap`).

It will have an effect only after https://github.com/NixOS/nixpkgs/pull/209063 gets merged. There `bootstrap -> gcc -> binutils -> glibc -> binutils` will have a chance to embed newer `libgcc_s.so.1`.
