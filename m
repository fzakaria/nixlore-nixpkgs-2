From: "takeda" <takeda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.cx_Freeze: 6.7 -> 6.8
Date: Wed, 22 Sep 2021 07:53:41 +0000
Message-ID: <138352.c924677064@nixpkgs.nixlore.dev>
In-Reply-To: <138352@nixpkgs.nixlore.dev>
References: <138352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138352#issuecomment-924677064
X-GitHub-Login: takeda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately this package is broken right now.

Since version 6.0 the substitution should be:

```nix
       prePatch = ''
          substituteInPlace cx_Freeze/freezer.py --replace "mtime = int(st.st_mtime)" "mtime = int(time.time())"
       ''
```

Unfortunately that's still not enough, because after fixing this I'm getting a permision error (when cx-freeze copies builtin libraries it also copies nix directories which are `r-xr-x-rx`.
