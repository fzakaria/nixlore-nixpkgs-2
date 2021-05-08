From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.science-constants-dimensional: patch dependency requirements
Date: Sat, 08 May 2021 14:46:13 +0000
Message-ID: <122198.c835389728@nixpkgs.nixlore.dev>
In-Reply-To: <122198@nixpkgs.nixlore.dev>
References: <122198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122198#issuecomment-835389728
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`hackage-packages.nix` is automatically generated, so it'll be overwritten.

Instead you can apply your change using `pkgs/development/haskell-modules/configuration-common.nix`. You also don't need to add a patch for this since we have a helper function to loosen version constraints (they are a very common problem for haskell packages): Something like the following should suffice:

```nix
  science-constants-dimensional = doJailbreak super.science-constants-dimensional;
```

Please also link your pull request in a comment next to the override, so we can check when it's possible to remove it again.
