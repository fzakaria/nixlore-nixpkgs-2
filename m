From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpq: init at 16.1
Date: Sat, 09 Dec 2023 15:25:23 +0000
Message-ID: <234470.c1848439523@nixpkgs.nixlore.dev>
In-Reply-To: <234470@nixpkgs.nixlore.dev>
References: <234470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234470#issuecomment-1848439523
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's a dependency of every single application that connects to a postgres database. As such I feel it deserves special considerations.

What other distros solve by adding more packages can be solved in nixpkgs by adding outputs (most common example is `.dev` in nixpkgs vs `-dev`/`-devel` elsewhere), so it's not entirely fair to compare the existence of packages in this repository with the existence of packages in others.

> Changing postgresql.lib to only include libpq is a breaking change and has so far caused a ton of bike-shedding conversations on what it should be, while 4 years later we're the only major package repository that doesn't ship this.

```
$ nix path-info -Sh /nix/store/pfl3xbpff2fw6l64d8n1qspb2dx7nl0c-postgresql-16.0-lib
/nix/store/pfl3xbpff2fw6l64d8n1qspb2dx7nl0c-postgresql-16.0-lib	 48.9M
$ nix path-info -Sh /nix/store/5r79b3yb2plzk0wgfvpz99rnk9w5vv3f-libpq-16.0
/nix/store/5r79b3yb2plzk0wgfvpz99rnk9w5vv3f-libpq-16.0	 41.5M
```

From a closure size perspective, this isn't much of a difference, so I think that using `postgresql.lib` is OK here or am I missing something?

I randomly checked a few packages that connect to postgres (`hydra_unstable`, `gdal`, `lemmy-server`) and all of them correctly depend on `postgresql.lib` in their runtime closure only.

Please correct me if I'm wrong, but that said, the main concern are cross-builds requiring `libpq.so` somewhere, correct?

> Having one additional package that builds in under a minute in a package repository of 80k+ is not a serious concern

I have a different one though: you don't add `libpq` anywhere as it's mostly for cross/static builds (assuming my stance above is correct).

The concern I have is that on postgres upgrades, required fixes for this package will be either missed or an additional burden for the postgresql maintainers because it's e.g. necessary to find out which `make` incantations are actually needed to only get `libpq` and nothing else.

I'm somewhat afraid that `libpq` will only hide potential breakage the same way relying on `.override` switches does.

Also, in an ideal world, not much of `.override {}` should be needed in the first place: defaults can be chosen per-platform (e.g. `fooSupport ? stdenv.isLinux` as a very simple example). In fact I didn't need anything to cross-build `postgresql.lib` against `pkgsCross.aarch64-multiplatform` and `pkgsMusl`.

Regarding (purely) static builds: even with a quick eval fix from me (removing the `stdenv'.hostPlatform.extensions.sharedLibrary`) it broke with numerous undefined reference errors unfortunately. Would be curious to know what's up there, but right now the `libpq.a` from this package seems broken as well, so this problem won't be fixed by this change anyways.

---

Finally, please note that I'm only raising concerns I have as a package-maintainer. This is not a strict :-1:, so please tell me if you disagree!
