From: "twhitehead" <twhitehead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.ovito: drop
Date: Sat, 13 Feb 2021 20:38:29 +0000
Message-ID: <113034.r589994477@nixpkgs.nixlore.dev>
In-Reply-To: <113034@nixpkgs.nixlore.dev>
References: <113034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113034#pullrequestreview-589994477
X-GitHub-Login: twhitehead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I did some more digging into the python side ovito and it seems things are a bit complex with the new commercial/FOSS split. The first bit is as I said before

* the commercial version supports python scripting in the GUI
* the FOSS version doesn't support python scripting in the GUI

but it seems upstream is also providing

* binary pypi python wheels for command line scripting

Unpacking the wheels reveal it is a combination of `.so` files and python wrapper files. It seems you can build the latter from the upstream FOSS source, but the former python bits are something that seem to only be present in the wheel.

Technically this means you could probably build a nix command-line python package by

* building the `.so` files from the upstream FOSS source
* and combining it with the python wrappers in the wheel

(i.e., swapping out the binary bits in the wheel for binary bits built against nix).

All  that  is obviously a lot different than this package though, so I think this is the best solution for now  is to just remove the python side as this pull request is doing.

Reviewed-by: twhitehead <twhitehead@users.noreply.github.com>
