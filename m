From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Fetcher testing
Date: Sun, 19 Sep 2021 19:38:34 +0000
Message-ID: <136022.c922525243@nixpkgs.nixlore.dev>
In-Reply-To: <136022@nixpkgs.nixlore.dev>
References: <136022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136022#issuecomment-922525243
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> will having all the expressions in `packageTests.X` slow something(eval?) down

This adds about as much overhead as a package would. In most use cases it would go unnoticed like any other package. In cases where the whole of Nixpkgs is traversed, those traversals look for the `recurseForDerivations` attribute, which is unset inside `packageTests`, causing it to be skipped. This works for `nix-build` (which shouldn't be used on all of Nixpkgs anyway) and it works for Hydra/`release.nix`. In this case, the attribute _names_ are shallow-copied into memory once more, but this is still insignificant and the same happens for `pkgsStatic` etc.
