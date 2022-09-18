From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `SDL_mixer` runtime closure pulls in `-dev` packages into games closures
Date: Sun, 18 Sep 2022 11:15:09 +0000
Message-ID: <191770.c1250247308@nixpkgs.nixlore.dev>
In-Reply-To: <191770@nixpkgs.nixlore.dev>
References: <191770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/191770#issuecomment-1250247308
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With 4 PRs above `fheroes2` closure does not have any `-dev` inputs anymore and gets 10% smaller:

Before: 227 packages, 623MB closure.
```
$ nix path-info -rsSh $(nix-build -A fheroes2) | nl | tail -n1 | unnix
   227  /<<NIX>>/fheroes2-0.9.19                   6.0M  622.8M
```
After: 210 packages, 558MB closure.
```
$ nix path-info -rsSh $(nix-build -A fheroes2) | nl | tail -n1 | unnix
   210  /<<NIX>>/fheroes2-0.9.19                   6.0M  557.6M
```
