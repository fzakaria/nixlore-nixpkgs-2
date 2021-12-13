From: "jyooru" <jyooru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request: tailwindcss cli
Date: Mon, 13 Dec 2021 09:39:18 +0000
Message-ID: <149333.c992278380@nixpkgs.nixlore.dev>
In-Reply-To: <149333@nixpkgs.nixlore.dev>
References: <149333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/149333#issuecomment-992278380
X-GitHub-Login: jyooru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've just tried installing it on my system and it's not working either.

search.nixos.org is updated hourly: https://github.com/NixOS/nixos-search/actions/workflows/cron-nixpkgs.yml
It seems to have broken 12 hours ago, but this was merged 2 days ago, and even running a local `nix search` doesn't show `nodePackages.tailwindcss`...

After a little investigation, it looks like there's a bigger problem here. 

I've tried a few PRs that add a new node package and none seem to be available on `nixos-unstable` but are available in the nixpkgs repository (eg `nix-build -A nodePackages.tailwindcss`.

For example, #129668, added 9th of July:
```
❯ nix-shell -p nodePackages.terser
error: attribute 'terser' missing
```
Where as running it through the master branch (through flakes):
```
❯ nix shell .#pkgs.nodePackages.terser
❯ terser --help
Usage: terser [options] [files...]
...
```

@Mic92, is this a bug worth making an issue for?
