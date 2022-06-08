From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nix shell does not provide Alex, Happy to Cabal-Install
Date: Wed, 08 Jun 2022 12:15:17 +0000
Message-ID: <176887.c1149837481@nixpkgs.nixlore.dev>
In-Reply-To: <176887@nixpkgs.nixlore.dev>
References: <176887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176887#issuecomment-1149837481
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @NixOS/haskell 

I was able to reproduce this locally as well.

It seems unfortunate that cabal-install doesn't know to take build-tools from Nix, although I guess it makes sense that it wouldn't know this.

--------------------------------------------

I feel like I've seen that another work-around for this is to use `v1-build`.  If I create the project layout as described above and run `nix-shell`, then `cabal v1-build`, cabal-install is able to build everything without explicitly needing to build `alex` and `happy`.  (Although I guess nothing is explicitly calling them. I didn't test what exactly `cabal v1-build` would do if `alex` or `happy` actually needed to be called.)

Here's one more issue that looks related: https://github.com/input-output-hk/haskell.nix/issues/839
