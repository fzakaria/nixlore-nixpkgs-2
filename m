From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] nixos-render-docs: add manual html renderer, use it for the nixos manual
Date: Thu, 23 Feb 2023 16:14:48 +0000
Message-ID: <217342.c1442052488@nixpkgs.nixlore.dev>
In-Reply-To: <217342@nixpkgs.nixlore.dev>
References: <217342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217342#issuecomment-1442052488
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `ln: failed to create symbolic link './doc-support/result/3n4brrn616lgmsbrw5mc3ifmv6iy6n2m-doc-support': Permission denied`

That definitely looks like a "dirty tree" issue. There's already a `result` symlink there so [this `ln`](https://github.com/NixOS/nixpkgs/blob/aff767f7eafd128672c2cfe5d33bec6d8d98e594/doc/default.nix#L20) interprets `doc-support/result` as a target *directory* rather than a target *filename*, and fails to create a link in that directory because it's in the store.

I *think* this should have been fixed by https://github.com/NixOS/nixpkgs/pull/215121?

EDIT: there's no `result` in `doc/.gitignore`, so maybe not...

EDIT: https://github.com/NixOS/nixpkgs/pull/217865
