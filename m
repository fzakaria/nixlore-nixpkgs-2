From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] dragonfly: init at 0.32.0
Date: Mon, 26 Jul 2021 01:58:12 +0000
Message-ID: <131526.c886314356@nixpkgs.nixlore.dev>
In-Reply-To: <131526@nixpkgs.nixlore.dev>
References: <131526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131526#issuecomment-886314356
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I think it should be all clean now. If someone here wants to test it, you can go grab a grammar like [kaldi-grammar-simple](https://github.com/daanzu/kaldi-grammar-simple) and run something like this in that folder:
`NIX_PATH=nixpkgs=/path/to/patched/nixpkgs nix-shell -p 'python38.withPackages(ps: with ps; [ dragonfly ])' --run 'python3 kaldi*mod*plus.py'`

I didn't package any grammars because I don't think many people would use the default grammar for very long and `override` would get unwieldy quickly.
