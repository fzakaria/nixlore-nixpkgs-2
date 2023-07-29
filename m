From: "alberand" <alberand@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xfsprogs: removed unneeded make configure invocation and build inputs
Date: Sat, 29 Jul 2023 11:26:29 +0000
Message-ID: <233765.c1656709263@nixpkgs.nixlore.dev>
In-Reply-To: <233765@nixpkgs.nixlore.dev>
References: <233765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233765#issuecomment-1656709263
X-GitHub-Login: alberand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In that case you might need to pull `libtool` and other dev-only depends (autoconf? automake? autoreconf hook?) explicitly as well. Those are usually done via `xfsprogs.overrideAttrs(oa: { nativeBuildInputs = oa.nativeBuildInputs ++ [ libtool ... ]; }` (just like `src`).

Thank you! Yes, the `nativeBuildInputs` and `preConfigure` (with `make configure`) solved the problem. But why is this needed? Why the nixpkg version doesn't need that dependencies? Not clear for me how overwriting `src` and `version` in derivation breaks it.
