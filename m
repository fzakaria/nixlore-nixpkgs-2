From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `pkgsCross.mingwW64.libusb1`: build fails with `nix-build`, succeeds with `nix-shell`
Date: Thu, 16 Nov 2023 16:37:50 +0000
Message-ID: <183400.c1814817009@nixpkgs.nixlore.dev>
In-Reply-To: <183400@nixpkgs.nixlore.dev>
References: <183400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/183400#issuecomment-1814817009
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@KoviRobi I suspect there were impurities in your environment but the difference is still weird.

I don't know why `--disable-static` would be there but not `--disable-dependency-tracking` 
https://github.com/NixOS/nixpkgs/blob/1bafe69ef07e8661c2cb4e769a3769a545ccc078/pkgs/stdenv/generic/setup.sh#L1262-L1276


Adding `dontAddDisableDepTrack` to the mingw build in https://github.com/NixOS/nixpkgs/pull/267920
