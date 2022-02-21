From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nix-env --upgrade` upgrades 'nix-2.3.10' to 'nix-2.3.10-x86_64-unknown-linux-musl'
Date: Mon, 21 Feb 2022 21:01:54 +0000
Message-ID: <118481.c1047225310@nixpkgs.nixlore.dev>
In-Reply-To: <118481@nixpkgs.nixlore.dev>
References: <118481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118481#issuecomment-1047225310
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think in your case the issue is rather that what nix assumes to be `<nixpkgs>` doesn't exist, namely the `/nix/nixpkgs` directory, which is not a special `/nix` path, but rather has been created by you manually on your other machine, I assume. Seems that maybe `NIX_PATH` leaked into the mips machine or the nix binary.
