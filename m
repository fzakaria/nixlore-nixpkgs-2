From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gcc: undeterministic info pages
Date: Thu, 04 May 2023 11:14:46 +0000
Message-ID: <229470.c1534585509@nixpkgs.nixlore.dev>
In-Reply-To: <229470@nixpkgs.nixlore.dev>
References: <229470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229470#issuecomment-1534585509
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`gcc/Makefile` is generated from `Makefile.in` at `./configure` time. `Makefile.in` is committed into `gcc`'s `.git` and is generated from `autogen Makefile.def` (and `Makefile.tpl`) (`autogen` is a program written in `guile`, somewhat heavy on depends).

`-info` output is split out for derivations with `outputs = ["info" ... ]` at `pkgs/build-support/setup-hooks/multiple-outputs.sh:    moveToOutput share/info "${!outputInfo}"`
