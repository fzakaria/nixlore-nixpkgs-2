From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.packages.ghc942: make it work
Date: Tue, 20 Sep 2022 17:09:32 +0000
Message-ID: <191618.c1252652964@nixpkgs.nixlore.dev>
In-Reply-To: <191618@nixpkgs.nixlore.dev>
References: <191618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191618#issuecomment-1252652964
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If you'd like me to split it into another PR I can do that for you.

Please do, I think it needs separate discussion.

My request would be to remove all overrides that don't actually lead to a working package. Which those are can be detected using:

```
nix-build maintainers/scripts/haskell/test-configurations.nix --keep-going --argstr files pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix
```

All failing packages are an override in the configuration, but don't build properly.
