From: "danc86" <danc86@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] fontbakery: init at 0.10.40
Date: Sat, 25 Nov 2023 22:33:00 +0000
Message-ID: <228099.c1826433952@nixpkgs.nixlore.dev>
In-Reply-To: <228099@nixpkgs.nixlore.dev>
References: <228099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228099#issuecomment-1826433952
X-GitHub-Login: danc86
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've rebased this PR, fixed the conflicts, and amended it as follows:

* latest upstream release of all packages
* added shaperglot, new dependency of fontbakery
* squashed all changes into each "init" commit
* used explicit `doCheck = true`
* used `substituteAll` nix function on nixpkgs-specific patches and commented them
* switched to upstream `Cargo.lock` for kurbopy
* moved opentype-sanitizer under `pkgs/by-name` and removed `rec` in favour of `mkDerivation (finalAttrs:`
* used `fetchpatch` for the one remaining open PR on fontbakery
* used `python311Packages` in all the commit messages, to trigger ofborg properly
