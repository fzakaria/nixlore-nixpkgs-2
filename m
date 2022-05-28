From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/43] treewide: start marking packages broken
Date: Sat, 28 May 2022 13:12:36 +0000
Message-ID: <173671.c1140262865@nixpkgs.nixlore.dev>
In-Reply-To: <173671@nixpkgs.nixlore.dev>
References: <173671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173671#issuecomment-1140262865
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Roughly steps I'm taking:

1. Generate list of all build statuses for all packages (with the list-broken-packages.py script from the gist)
2. Filter out the packages with status 1 (package directly broken)
3. Filter out a single platform (e.g. x86_64-darwin) with a grep on the platform double (`rg x86_64-darwin`)
4. Remove the platform descriptor `rev FILE | cut -d'.' -f2- | rev`
5. Edit the `pkgs/common-updater/scripts/mark-broken` script to set `broken = true || stdenv.isDarwin` (or whatever platform is now in consideration). Note that broken = true is added to prevent the mark-broken script from breaking. Needs to be removed in next step.
6. `find -name "*.nix" -type f -exec sed -f sed-script.sed -i {} \;` with sed-script.sed contents: `s/broken = true || /broken = /g`
