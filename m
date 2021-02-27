From: "bobrik" <bobrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/71] Native support for Apple Silicon
Date: Sat, 27 Feb 2021 04:22:30 +0000
Message-ID: <105026.c787001893@nixpkgs.nixlore.dev>
In-Reply-To: <105026@nixpkgs.nixlore.dev>
References: <105026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105026#issuecomment-787001893
X-GitHub-Login: bobrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat the latest evaluation forced stdenv rebuild and it looks good, at least for now.

@thefloweringash a bunch of fixes landed in staging since the last rebase:

* #113751 for `libglvnd`
* #114487 for `llvmPackages_11.openmp`
* #114319 for `aws-c-common`
* #114257 for `python3Packages.parso`
* #114255 for `python3Packges.curio`
* #114158 for `pythonPackages.sqlalchemy`
* #114516 for `soxr`
* #114617 for `python3Packages.py-cpuinfo`
* #114580 for `python3Packages.watchdog`
* #114616 for `python3Packages.grpcio`
* #114707 for `cryptopp`

Another rebase would be great to see where we stand. Some things are waiting:

* #114526 + #114525 for `ocaml`
* #114530 for `python37Packages.setuptools` (plus Python 2.7, which seemingly cannot die)
* #114702 fo `python38Packages.gssapi`
* #114527 for `perl` (looks like the conflict was only for 5.32.1 after all)
* #114589 for `erlang`
* #114686 for `graphviz` via `llvmPackages_11.libcxx`
* #114814 for `aws-c-io`

I've noticed that `gtk2` and `libtheora` also need the `MACOSX_DEPLOYMENT_TARGET` clamp.

Also let me know what you think I should do with https://github.com/NixOS/nixpkgs/pull/105026#issuecomment-785671775.
