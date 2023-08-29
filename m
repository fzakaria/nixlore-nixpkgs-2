From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shellify: init at 0.10.0.3
Date: Tue, 29 Aug 2023 10:48:48 +0000
Message-ID: <251626.c1697203874@nixpkgs.nixlore.dev>
In-Reply-To: <251626@nixpkgs.nixlore.dev>
References: <251626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251626#issuecomment-1697203874
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, one thing I totally forgot but now remembered, mentioning it for future reference:

Running just `nix pathinfo ./result` you only see the outpath of your build, which is not a terribly useful information.
By "checking the closure with nix pathinfo" I meant either running `nix path-info -r` which lists all dependencies. This should e.g. not list ghc. Or running `nix path-info -Sh` which shows the size of the closure. Both commands are sometimes useful to double check that the Haskell binary really does not contain a reference to a library output, which can e.g. happen with template-haskell …
