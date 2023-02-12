From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] agda: 2.6.2.2 -> 2.6.3
Date: Sun, 12 Feb 2023 21:00:47 +0000
Message-ID: <213896.c1427131753@nixpkgs.nixlore.dev>
In-Reply-To: <213896@nixpkgs.nixlore.dev>
References: <213896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213896#issuecomment-1427131753
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did so. As this pull request touches `update-stackage.sh`, here are the steps required to test this locally:

0. Check out the branch.
1. Edit maintainers/scripts/haskell/update-stackage.sh so the script doesn't abort if no new Stackage version exists.
2. Run `./maintainers/scripts/haskell/update-stackage.sh`
3. Run `./maintainers/scripts/haskell/update-hackage.sh`
4. Run `./maintainers/scripts/haskell/regenerate-hackage-packages.sh`
5. Run `nix-shell -I nixpkgs=$PWD -p "agda.withPackages (p: [ p.agda-categories p.standard-library p.cubical p.agdarsec p.agda-prelude p.functional-linear-algebra ])"`

Only then will Agda-2.6.3 be visible.
