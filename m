From: "tex" <tex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cups crashing
Date: Wed, 16 Dec 2020 19:44:58 +0000
Message-ID: <107011.c746903599@nixpkgs.nixlore.dev>
In-Reply-To: <107011@nixpkgs.nixlore.dev>
References: <107011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107011#issuecomment-746903599
X-GitHub-Login: tex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to fetch too many packages, some ~8GB... I already have ability to pick my version with
```
nixpkgs.config.packageOverrides = pkgs: {
      stable = import <nixos-20.09> {
        # pass the nixpkgs config to the stable alias
        # to ensure `allowUnfree = true;` is propagated:
        config = config.nixpkgs.config;
      };
...
```
so I just want to tell to services.printing to use stable.cups.
