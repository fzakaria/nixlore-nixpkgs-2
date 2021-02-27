From: "jdnixx" <jdnixx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: MEGAsync - Segmentation fault
Date: Sat, 27 Feb 2021 23:36:05 +0000
Message-ID: <112572.c787204254@nixpkgs.nixlore.dev>
In-Reply-To: <112572@nixpkgs.nixlore.dev>
References: <112572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112572#issuecomment-787204254
X-GitHub-Login: jdnixx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does anyone know how to specify an older version of cryptopp, as a stopgap until this is fixed upstream? I'm in desperate need of getting Megasync to work again.
> 
> The overlay above isn't working for me on Unstable.

@JonathanReeve can't you just use michojel's overlay above, or an older version of the megasync package entirely?

The latter is what I'm doing rn, just stick this in your `configuration.nix`:

```
environment.systemPackages = 
        let OLDMEGASYNC = import (pkgs.fetchzip {
        url = "https://github.com/NixOS/nixpkgs/archive/4a7f99d55d299453a9c2397f90b33d1120669775.tar.gz";
        sha256 = "14sdgw2am5k66im2vwb8139k5zxiywh3wy6bgfqbrqx2p4zlc3m7"; }) { config = { allowUnfree=true; }; }; in
  with pkgs; [
        ...
        OLDMEGASYNC.megasync
  ];
```

Which pins commit 4a7f99d55d299453a9c2397f90b33d1120669775 (which still uses megasync 4.3.5.0)
