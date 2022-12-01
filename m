From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/doc: render option values using `lib.generators.toPretty`
Date: Thu, 01 Dec 2022 17:48:14 +0000
Message-ID: <199363.c1334132282@nixpkgs.nixlore.dev>
In-Reply-To: <199363@nixpkgs.nixlore.dev>
References: <199363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199363#issuecomment-1334132282
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I went with my `_module.sources` idea and isolated the prefix lookup logic into a new function `lib.strings.lookupPrefix`.
That way it's not NixOS-specific, module sources are responsible for identifying themselves, and we can bake the nixpkgs source in (which will always be used for the `_module` options if those are rendered).

Also moved the `<source/path>` rendering down to XSLT; other consumers get a {source, path, url?} attrset which they are free to render as they wish.

I still think it's fine to allow sources with colliding `name`s, e.g. when Nix gets lazy trees we might somehow want to have roots for both `"${flake}"` and `toString flake` in certain situations.

I've tested this in a variety of situations and I've got PRs ready for home-manager, nmd and nixos-search.
