From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs29: 29.1-rc1 -> 29.1
Date: Mon, 31 Jul 2023 03:38:19 +0000
Message-ID: <246169.c1657463700@nixpkgs.nixlore.dev>
In-Reply-To: <246169@nixpkgs.nixlore.dev>
References: <246169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246169#issuecomment-1657463700
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> To sum up, there is no alternative to a) bump the version and b) run nixos-rebuild test or switch and obtain the expected hash from there.

Well, you can just build the package without having to eval the entire nixos. 

```sh
cd $WHEREEVER_YOU_CLONED_NIXPKGS
git checkout -b my_local_version upstream/nixos-unstable # less rebuilding when working against unstable compared to master
# now bump the version, and then
nix build -f . emacs-29  # build whatever thing you are working on - it will show you the proper hash here
```

Much faster than running `nixos-rebuild`.
