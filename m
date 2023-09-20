From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3 "Found duplicated packages in closure"
Date: Wed, 20 Sep 2023 06:58:23 +0000
Message-ID: <255810.c1727082256@nixpkgs.nixlore.dev>
In-Reply-To: <255810@nixpkgs.nixlore.dev>
References: <255810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255810#issuecomment-1727082256
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe what you're doing isn't changing pythonForBuild too. Are you using `packageOverrides` like the docs show?

Please post a reproducer which can be run in the nixpkgs dir

```nix
{ pkgs ? import ./. { } }:

...
``` 



Could be because of https://github.com/NixOS/nixpkgs/commit/a3916398458f9dee7efb6cc12bc2b1d28980d38e

will have to be investigated with nix-diff

CC @kip93
