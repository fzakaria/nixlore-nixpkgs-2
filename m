From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libertinus: 6.9 -> 7.040
Date: Sun, 08 Aug 2021 13:33:19 +0000
Message-ID: <132297.c894798634@nixpkgs.nixlore.dev>
In-Reply-To: <132297@nixpkgs.nixlore.dev>
References: <132297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132297#issuecomment-894798634
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, for future reference: I got different results when trying to compute the sha256 of the package vs the format that the .nix file appears to expect. My first approach was to do
>
> ```
> $ sha256sum Libertinus-7.040.tar.xz 
> 7fe9f022722d1c1cc67dc2c28a110b3bb55bae3575196160d2422c89333b3850  Libertinus-7.040.tar.xz
> ```
>
> ...but since it was of a different length and format from the previous sha256 value (`0765a7w0askkhrjmjk638gcm9h6fcm1jpaza8iw9afr3sz1s0xlq`), I looked into the docs for hints. I found the following passage in in the ["Quick Start to Adding a Package"](https://nixos.org/manual/nixpkgs/stable/#chap-quick-start) chapter (which is linked from the "no search results" page since [NixOS/nixos-search#256](https://github.com/NixOS/nixos-search/pull/256)):
>
> > You can use `nix-prefetch-url url` to get the SHA-256 hash of source distributions.
>
> ...but it didn't explain how to actually do it, so I searched for "sha256" and found an example in the ["How to install Cataclysm DDA"](https://nixos.org/manual/nixpkgs/stable/#how-to-install-cataclysm-dda) section, which I adapted as follows:
>
> ```
> $ nix-prefetch-url --unpack "https://github.com/alerque/libertinus/archive/v7.040.tar.gz"
> unpacking...
> [8.1 MiB DL]
> path is '/nix/store/2k1x5jbv4xpsjb1dlqs387v6nqfsj345-v7.040.tar.gz'
> 0i68ka4s9lkf13km6gl2wgwscamhbq792arscp5wyha7l6qycq17
> ```
usually i get the hash by just filling the sha256 field with 52 zeroes (`52i0<esc>` in vim) and then building the package `nix-build '.' -A libertinus` and copying the hash it gives you
