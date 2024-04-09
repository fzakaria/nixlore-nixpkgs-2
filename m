From: "bsima" <bsima@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webkitgtk: limit build cores
Date: Tue, 09 Apr 2024 01:49:28 +0000
Message-ID: <216363.c2043998790@nixpkgs.nixlore.dev>
In-Reply-To: <216363@nixpkgs.nixlore.dev>
References: <216363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216363#issuecomment-2043998790
X-GitHub-Login: bsima
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was getting OOM'ed on a machine with 64 cores and 128 GB of ram. The `ninjaFlagsArray` snippet above didn't do anything for me, but what did help finally build webkitgtk is:

1. `zram.enable = true;`
2. use ccache https://nixos.wiki/wiki/CCache
3. wait a long time

I think setting `NUMBER_OF_PROCESSORS=$NIX_BUILD_CORES` might help, consider [this code in the webkit build system](https://github.com/WebKit/WebKit/blob/a22b4ce00cb59b781765ba20e28a893471c55053/Tools/Scripts/build-webkit#L308-L312). But I don't wanna invalidate my cache and wait like 8 hours for it to re-build, so I haven't tested this.
