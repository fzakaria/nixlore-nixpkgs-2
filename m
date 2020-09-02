From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkDerivation: Introduce .inputDerivation for shell.nix build convenience
Date: Wed, 02 Sep 2020 19:28:48 +0000
Message-ID: <95536.c685949757@nixpkgs.nixlore.dev>
In-Reply-To: <95536@nixpkgs.nixlore.dev>
References: <95536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95536#issuecomment-685949757
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By the way, how does this differ from the derivation built by `nix develop`? E.g.
```
$ nix develop --profile ./profile -c 'true'
$ head ./profile
declare -x ACLOCAL_PATH="/nix/store/9004si374yl96j6jyfgjydqh7l6frjfz-bison-3.5.1/share/aclocal:...
declare -x AR="ar"
declare -x AS="as"
...
```

This derivation is constructed from the original derivation here: https://github.com/NixOS/nix/blob/94a043ff3b0e9de92bdb62372f9a82186d8e871c/src/nix/develop.cc#L111-L143

You can subsequently enter a saved shell by doing `nix develop ./profile` BTW.
