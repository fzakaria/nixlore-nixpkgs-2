From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchgit: inherit allowedRequisites in mkDerivation
Date: Wed, 22 Jun 2022 10:18:49 +0000
Message-ID: <177326.c1162917423@nixpkgs.nixlore.dev>
In-Reply-To: <177326@nixpkgs.nixlore.dev>
References: <177326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177326#issuecomment-1162917423
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Going for staging doesn't really help because of the output caching. Instead, you can test this with a script like

```bash
set -ex
srcs=( $(
  grep -l NIX_GIT_SSL_CAINFO $(
    nix-store --store /tmp/store -qR $(
      nix-instantiate --store /tmp/store nixos/release.nix -A iso_gnome) \
    | grep '\.drv' \
    | sed -e 's_/nix/store_/tmp/store/nix/store_') \
  | sed -e 's_/tmp/store__'
) )
nix-build --store /tmp/store -A bash -A git -A gitMinimal -A git-lfs -A stdenv -A stdenvNoCC -A cacert -A nukeReferences
nix-build --store /tmp/store ${srcs[0]}
nix-build --store /tmp/store --option substitute false ${srcs[@]} 
```

All sources for `iso_gnome`, `iso_plasma5` and `amazonImage` are ok, so I think we can just go for it and set the strict default.
