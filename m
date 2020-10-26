From: "deviant" <deviant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iosevka-bin: add support for variants
Date: Mon, 26 Oct 2020 18:09:46 +0000
Message-ID: <101132.c716730864@nixpkgs.nixlore.dev>
In-Reply-To: <101132@nixpkgs.nixlore.dev>
References: <101132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101132#issuecomment-716730864
X-GitHub-Login: deviant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alyssais using `fetchzip` requires either setting `name` to `ttc-${_name}-${version}.zip`, or passing `--name $name-bin-$version` to `nix-prefetch-url` (since the package name now affects the output hash, due to Nix incorporating the vanity part of store paths into its hashing logic). In addition, `fetchzip` cannot use `pname`/`version`, making the derivation even more messy.
