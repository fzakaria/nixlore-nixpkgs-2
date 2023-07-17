From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stdenv: assertion '(final).hasSharedLibraries' failed
Date: Mon, 17 Jul 2023 20:32:23 +0000
Message-ID: <244045.c1638828450@nixpkgs.nixlore.dev>
In-Reply-To: <244045@nixpkgs.nixlore.dev>
References: <244045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244045#issuecomment-1638828450
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With something like https://github.com/NixOS/nix/pull/8711 we can deterministically crash the eval:
```
$ NIX_VALIDATE_EVAL_NONDETERMINISM=1 nix-instantiate -E 'with import <nixpkgs> {}; nix'
error:
...
       error: assertion '(final).hasSharedLibraries' failed
```
