From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell infrastructure: moving forward without peti
Date: Fri, 30 Apr 2021 19:59:57 +0000
Message-ID: <121140.c830348301@nixpkgs.nixlore.dev>
In-Reply-To: <121140@nixpkgs.nixlore.dev>
References: <121140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121140#issuecomment-830348301
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI:

~~~~
$ cat update-haskell-package-list
#! /usr/bin/env bash

set -eu -o pipefail
trap "rm haskell-in-nixpkgs.csv-old haskell-in-nixpkgs.csv" 0

cd ~/src/package-list

cabal -v0 v2-run generate-nixpkgs-haskell-package-list >haskell-in-nixpkgs.csv
curl --silent  http://hackage.haskell.org/distro/NixOS/packages.csv >haskell-in-nixpkgs.csv-old
perl -p -i -e 'chomp if eof' haskell-in-nixpkgs.csv
if ! diff -uw haskell-in-nixpkgs.csv-old haskell-in-nixpkgs.csv; then
  echo ""
  echo "Press RETURN to upload, otherwise abort with CTRL-C ..."
  read idontcare
  curl -u "PeterSimons:$(pass show hackage.haskell.org | head -1)" --digest -H "Content-type: text/csv" -T haskell-in-nixpkgs.csv http://hackage.haskell.org/distro/NixOS/packages.csv
else
  echo "no changes"
fi
~~~~

The executable that generates the CSV file lives at https://github.com/peti/package-list.
