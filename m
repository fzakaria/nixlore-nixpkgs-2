From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.types.stringLike: init
Date: Thu, 21 Sep 2023 21:47:40 +0000
Message-ID: <256353.r1638754480@nixpkgs.nixlore.dev>
In-Reply-To: <256353@nixpkgs.nixlore.dev>
References: <256353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256353#pullrequestreview-1638754480
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I think we should have more descriptive types than this, "string-like" is too arbitrary, mainly just based on what Nix builtins consider strings. This doesn't really have a coherent meaning in e.g. a NixOS system.

For the issue you linked, it seems like a path type specifically for runtime paths would be better, e.g. `types.runtimePath`. You might also want to allow relative paths, `types.relativePath` or `types.subpath` (see also [`lib.path.subpath.normalise`](https://nixos.org/manual/nixpkgs/unstable#function-library-lib.path.subpath.normalise) and [`lib.path.subpath.isValid`](https://nixos.org/manual/nixpkgs/unstable#function-library-lib.path.subpath.isValid)). If you need to accept both, this could be `either runtimePath relativePath`. These are just some quick ideas, and other use cases might have other types that would be more fitting. It would be great to spend some time to think about this.

And in any case, there should be [docs](https://nixos.org/manual/nixos/stable/#sec-option-types) and [tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests/modules.sh) for any new types.
