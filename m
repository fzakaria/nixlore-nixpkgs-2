From: "siriobalmelli" <siriobalmelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] replacement: init at 0.4.4
Date: Sat, 22 Aug 2020 15:56:46 +0000
Message-ID: <95210.c678657501@nixpkgs.nixlore.dev>
In-Reply-To: <95210@nixpkgs.nixlore.dev>
References: <95210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95210#issuecomment-678657501
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It is a bit questionable whether we should include this package, see https://discourse.nixos.org/t/we-need-more-defined-guidelines-for-package-inclusion/3592. Is anybody other than you using this @siriobalmelli? Alternatively you could also use [NUR](https://github.com/nix-community/NUR) to distribute the package.

I see what you mean.

This particular package has been around since 2018 and is in use downstream of me. You will see in the project history that a nix derivation was first added [in day 2 of development](https://github.com/siriobalmelli/replacement/commit/6b6f60ee7865ad6cc2001ce9adb795a515d641e7).

Part of the motivation in trying to get it accepted into nixpkgs is so those downstreams don't have to always point to https://github.com/siriobalmelli-foss/nixpkgs or use a custom import like:

```nix
  replacement = import (builtins.fetchGit {
    url = "https://siriobalmelli@github.com/siriobalmelli/replacement.git";
    ref = "master";
    }) {};
```

Re: maintenance I don't foresee a problem - Nix is in heavy use in our shop, I am a regular contributor to nixpkgs and I'm signing off as the maintainer of this package: I can always be pinged if it becomes a problem later.

In getting adoption for Nix with other engineers, it would be of *enormous* aid having them be able to install Nix [as per standard](https://nixos.org/download.html) and then just run `nix-env -iA "nixpkgs.replacement"`

Based on the above, please consider merging this: it makes it that much more productive to contribute to nixpkgs in my own time if I can leverage the same nixpkgs to improve efficiency on other projects :)
