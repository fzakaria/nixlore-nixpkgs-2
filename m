From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3.pkgs: fix splice through unsupported hosts
Date: Sat, 28 Jan 2023 07:25:56 +0000
Message-ID: <212832.c1407318384@nixpkgs.nixlore.dev>
In-Reply-To: <212832@nixpkgs.nixlore.dev>
References: <212832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212832#issuecomment-1407318384
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> but the check in `ensurePythonModules` would kick in first,

https://github.com/NixOS/nixpkgs/blob/de836e3ecd20d3388b488d50933fa19272fa7c53/pkgs/development/interpreters/python/default.nix#L34-L41

> triggering the meta check because of the equality check in the implementation of `hasPythonModule`

https://github.com/NixOS/nixpkgs/blob/76be8d2d04a00e5e2df6fa147dfc4797874edc97/pkgs/development/interpreters/python/python-packages-base.nix#L45

I would love to know why that equality check is there.

Also, **testing meta-check-failing derivations for equality against each other shouldn't `throw`, should it?**

> the meta checks would be triggered even though the only attribute being accessed on the unsupported derivation was `__spliced`.

Yeah they should only be triggered upon access to `(builtins.derivation drvAttrs).drvPath`, since Nix equality among derivations is implemented by comparing `.outPath`.
