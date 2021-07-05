From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Fix GHC not building with musl
Date: Mon, 05 Jul 2021 01:55:18 +0000
Message-ID: <129289.c873724836@nixpkgs.nixlore.dev>
In-Reply-To: <129289@nixpkgs.nixlore.dev>
References: <129289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129289#issuecomment-873724836
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like I broke the nixpkgs manual with my new doc-related config options:

```
ghc.mk:184: *** BUILD_SPHINX_PDF=YES, but `xelatex` was not found. Install `xelatex`, then rerun `./configure`.

builder for '/nix/store/zy6asc6hsdrqg8s3nspcx7x99awnibs1-ghc-8.10.4.drv' failed with exit code 2
```

https://github.com/NixOS/nixpkgs/runs/2986064008?check_suite_focus=true#step:5:3174

Not sure why yet.

**Edit:**

Probably because GHC's `./configure` does dynamic setting of `BUILD_SPHINX_PDF`:

```sh
    if test -n "$XELATEX"; then
        BUILD_SPHINX_PDF=YES
    else
        BUILD_SPHINX_PDF=NO
    fi
```

https://gitlab.haskell.org/ghc/ghc/-/blob/6a01e28f4204ec17c587931311711fa76e0ea08d/configure.ac#L1383-1387

and by putting it explicitly in `buildMK` I override that.
