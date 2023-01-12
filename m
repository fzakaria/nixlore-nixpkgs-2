From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] poetry: don't use poetry2nix
Date: Thu, 12 Jan 2023 03:01:16 +0000
Message-ID: <209534.c1379750192@nixpkgs.nixlore.dev>
In-Reply-To: <209534@nixpkgs.nixlore.dev>
References: <209534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209534#issuecomment-1379750192
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> remove me as a maintainer from the package

Which package exactly? You're not listed as a maintainer of what is currently `python3Packages.poetry`.

> IMHO this is the exact opposite direction to what nixpkgs should go towards as I see the current Python maintenance model in nixpkgs as unsustainable, and for the lack of a better word to express it, insane.

I think it's working pretty well actually, as proven by e.g. the fact that we can keep a package like Home Assistant that has more than a thousand direct dependencies working.
I also think it's much more sane security-wise than using a lock file for every package and not updating a dependency unless upstream does.
Finally, we run tests for most `python3Packages` which makes me much more confident about them actually working properly. Especially the many that require, on NixOS, patching in paths to non-Python dependencies.

> > The use of poetry2nix within Nixpkgs is discouraged
> 
> By who exactly? By what decree?

By the people who mostly maintain the Python packages. See [#python:nixos.org](https://matrix.to/#/#python:nixos.org).
