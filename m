From: "prsteele" <prsteele@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages: mark some broken packages as not broken
Date: Sat, 28 Jan 2023 18:00:28 +0000
Message-ID: <211517.c1407452755@nixpkgs.nixlore.dev>
In-Reply-To: <211517@nixpkgs.nixlore.dev>
References: <211517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211517#issuecomment-1407452755
X-GitHub-Login: prsteele
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking into this. I'll note that I ran into (what seems like) a bug on the current `haskell-updates` branch. In `configuration-common.nix`, line 1376, we have

```
  hls-hlint-plugin = super.hls-hlint-plugin.override {
    # For "ghc-lib" flag see https://github.com/haskell/haskell-language-server/issues/3185#issuecomment-1250264515
    hlint = enableCabalFlag "ghc-lib" super.hlint;
    apply-refact = self.apply-refact_0_11_0_0;
  };
```

It seems like `self.apply-refact_0_11_0_0` doesn't exist.
