From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskell.packages.ghc96: bump memory and parallel
Date: Mon, 27 Mar 2023 13:47:24 +0000
Message-ID: <223284.c1485130371@nixpkgs.nixlore.dev>
In-Reply-To: <223284@nixpkgs.nixlore.dev>
References: <223284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223284#issuecomment-1485130371
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seemed like without changing the name, the options like `stripLen` or `extraPrefix` are ignored. I got this last commit to build using such test:
> 
> ```nix
> (import ./. {}).haskell.packages.ghc961.ghcWithPackages (p: [ p.memory	p.parallel ]) 
> ```

Patches are terrible to iterate on because the postprocessing happens before the hashing. You always need to invalidate the hash when changing any options on the patch.
