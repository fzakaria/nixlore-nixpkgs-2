From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetch-kde-qt.sh: use mirrorlist files to get sha256 sums
Date: Thu, 18 Nov 2021 20:43:32 +0000
Message-ID: <141876.c973246095@nixpkgs.nixlore.dev>
In-Reply-To: <141876@nixpkgs.nixlore.dev>
References: <141876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141876#issuecomment-973246095
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

test script to update all sources

takes around 6 minutes for 500 hashes - still slow, probably is hitting the server's rate limit
total file size would be 3.5 GByte
```sh
#!/usr/bin/env bash

# run this in nixpkgs/

pkglist=()
while read srcs
do
  grep -F 'fetch-kde-qt.sh' $srcs >/dev/null || continue
  pkg=$(dirname $srcs)
  echo "$pkg"
  #echo "$pkg/fetch.sh"
  #echo "$pkg" | grep ^pkgs/development/libraries/qt-5/ >/dev/null && continue # known to work
  #echo "$pkg" | grep ^pkgs/development/libraries/qt-6/ >/dev/null && continue # known to work
  pkglist+=("$pkg")
  ./maintainers/scripts/fetch-kde-qt.sh $pkg/
done < <(find pkgs/ -name srcs.nix)

x=""
for pkg in "${pkglist[@]}"
do
  x+=" $pkg/srcs.nix"
done
echo "compare all:"
echo "git diff $x"
```
