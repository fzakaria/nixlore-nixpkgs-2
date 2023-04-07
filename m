From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv: Nix-driven bootstrap of gcc
Date: Fri, 07 Apr 2023 18:57:43 +0000
Message-ID: <209870.c1500550903@nixpkgs.nixlore.dev>
In-Reply-To: <209870@nixpkgs.nixlore.dev>
References: <209870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209870#issuecomment-1500550903
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, `gfortran.cc.lib` stopped installing `libstdc++.so`:

`master`:
```
$ find $(nix-build -A gfortran.cc.lib) | fgrep libstdc++.so
/nix/store/7d41l3501g0l2n6b2w06rz7j3k4p04mc-gfortran-12.2.0-lib/lib/libstdc++.so.6.0.30
/nix/store/7d41l3501g0l2n6b2w06rz7j3k4p04mc-gfortran-12.2.0-lib/lib/libstdc++.so.6.0.30-gdb.py
/nix/store/7d41l3501g0l2n6b2w06rz7j3k4p04mc-gfortran-12.2.0-lib/lib/libstdc++.so
/nix/store/7d41l3501g0l2n6b2w06rz7j3k4p04mc-gfortran-12.2.0-lib/lib/libstdc++.so.6
```
`staging`:
```
$ find $(nix-build -A gfortran.cc.lib) | fgrep libstdc++.so
<empty>
```
I suspect we did not have to pull `gcc`'s libraries into the `gfortran` `cc` driver explicitly previously and `-lstdc++` used to Just Work (as expected). Now we don't and it breaks. I think `gfortran` driver should ideally expose visible `-lstdc++`.
