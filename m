From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs.retroarchFull on aarch64 install/build failure
Date: Wed, 24 Aug 2022 11:40:28 +0000
Message-ID: <188091.c1225602459@nixpkgs.nixlore.dev>
In-Reply-To: <188091@nixpkgs.nixlore.dev>
References: <188091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188091#issuecomment-1225602459
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another option is remove `aarch64-linux` in `meta.platforms` only for this specific core (or alternatively, add `aarch64-linux in `meta.badPlatforms`). This is how the `retroarchFull` package is defined:

```nix
{
  retroarchFull = retroarch.override {
    cores = builtins.filter
      # Remove cores not supported on platform
      (c: c ? libretroCore && (lib.meta.availableOn stdenv.hostPlatform c))
      (builtins.attrValues libretro);
  };
}
```

So `retroarchFull` should be composed only for the platforms that are supported in that arch.

However, of course, fixing compilation if possible is a better solution.
