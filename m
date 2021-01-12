From: "ThibautMarty" <ThibautMarty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] asciidoc: 8.6.9 -> 9.0.4
Date: Tue, 12 Jan 2021 17:17:21 +0000
Message-ID: <102398.c758809580@nixpkgs.nixlore.dev>
In-Reply-To: <102398@nixpkgs.nixlore.dev>
References: <102398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102398#issuecomment-758809580
X-GitHub-Login: ThibautMarty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it possible to fix the asciidoc package when used in a cross-compiled package? If I'm not wrong it's currently broken.
For instance, ccache has asciidoc in its nativeBuildInputs and I get (with this patch applied):
```
nix-repl> builtins.filter (p: lib.getName p == "asciidoc") ccache.nativeBuildInputs
[ «derivation /nix/store/i1z08c0gbjm9217h3kjd0jsb0z4z1qwg-asciidoc-9.0.4.drv» ]

nix-repl> builtins.filter (p: lib.getName p == "asciidoc") pkgsCross.aarch64-multiplatform.ccache.nativeBuildInputs
[ «derivation /nix/store/l9sysn6s2r9wbyh58sa11ds2dpygw8n1-asciidoc-9.0.4-aarch64-unknown-linux-gnu.drv» ]
```
I'd expect to get the same derivation for asciidoc in both cases. In particular, in the latter derivation the python scripts have aarch64 python shebangs (In fact the build fails somewhere on several nixpkgs commits I tried: so I'm not 100% sure but I remembered this).

I suppose handling dependencies without going through the *Inputs scheme (e.g., `sed -e "s|dot|${graphviz}/bin/dot|g"`) is expected to break cross compilation? And/or maybe asciidoc should not be in nativeBuildInputs but in an other *Inputs (it is some kind of compiler)?
