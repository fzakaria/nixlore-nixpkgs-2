From: "hasufell" <hasufell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell-language-server missing wrapping scripts checking ABI compatibility
Date: Fri, 23 Sep 2022 01:46:04 +0000
Message-ID: <175565.c1255718013@nixpkgs.nixlore.dev>
In-Reply-To: <175565@nixpkgs.nixlore.dev>
References: <175565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175565#issuecomment-1255718013
X-GitHub-Login: hasufell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The issue here is, that the abi-script basically compares the output of ghc-pkg list during buildtime of hls with the output at runtime. But we in the nixverse use the ghc-pkg database extensively for customization. Every interactive nix-shell or every ghcWithPackages will have a different list of packages installed and they will all be listed by ghc-pkg. (I didn‘t fully understand this before, but now I think I mainly got it.)

As a workaround, just compare the abi hashes of the `ghc` and `base` boot packages. That should already catch most, if not all.
