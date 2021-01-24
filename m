From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove stdenv where not needed
Date: Sun, 24 Jan 2021 13:22:53 +0000
Message-ID: <110687.c766347421@nixpkgs.nixlore.dev>
In-Reply-To: <110687@nixpkgs.nixlore.dev>
References: <110687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110687#issuecomment-766347421
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How do we verify that we did not remove it accidentally from plugins that are not evaluated by ofborg like we did with the lib migration around 5 times or so?

I use the following sanity checks locally:
* `nix-env -qa --json --file .` => should throw no error
* `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"` => should return no rebuilds

Any other suggestions welcome!
