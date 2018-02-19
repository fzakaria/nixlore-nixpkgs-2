From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to manually replicate/reproduce/obtain the sha256 hash specified in Nix with fetchgit or fetchFromGitHub?
Date: Mon, 19 Feb 2018 08:43:42 +0000
Message-ID: <191128.c1246030381@nixpkgs.nixlore.dev>
In-Reply-To: <191128@nixpkgs.nixlore.dev>
References: <191128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/191128#issuecomment-1246030381
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Your command is not matching the stuff in fetchFromGitHub. Here is a real example (as opposed to example hardcoded in docs): https://github.com/NixOS/nixpkgs/blob/a78a1d61b56405aeaf04c173e4e3eebbc7cc52b8/pkgs/applications/altcoins/bitcoin-unlimited.nix

If we look into https://github.com/bitcoinunlimited/bitcoinunlimited, we see that the tag `v1.0.2.0` corresponds to commit `9fcdbf50585744696c74c162398cea4f026efda4`.

If we try your command:

    $ nix-prefetch-url --unpack https://github.com/bitcoinunlimited/bitcoinunlimited/archive/9fcdbf50585744696c74c162398cea4f026efda4.tar.gz
    ...
    0v8gkjwl9ivqkq2gj03gsw4syirwnmgb2mrvix7700cnb3xghzbn

That's a totally different hash than that in the `.nix` file above.

Any ideas?
