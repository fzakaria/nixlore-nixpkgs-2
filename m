From: "thufschmitt" <thufschmitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] nix: 2.3.16 -> 2.4
Date: Wed, 10 Nov 2021 15:06:54 +0000
Message-ID: <144197.c965351423@nixpkgs.nixlore.dev>
In-Reply-To: <144197@nixpkgs.nixlore.dev>
References: <144197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144197#issuecomment-965351423
X-GitHub-Login: thufschmitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For the fix, [Eelco suggests `--store`](https://github.com/NixOS/nix/pull/5529#discussion_r746537748) instead. Did you try that?

I didn’t try it, but I think this isn’t gonna work, because `--store foo` will bind-mount `foo` on top of `/nix` (so hide `$src`). `--store local?store=$PWD/.store` should work, but it’s essentially the same as setting `NIX_STORE_DIR`
