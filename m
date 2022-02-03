From: "hqurve" <hqurve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix search does not show Node packages
Date: Thu, 03 Feb 2022 12:20:40 +0000
Message-ID: <157851.c1028934930@nixpkgs.nixlore.dev>
In-Reply-To: <157851@nixpkgs.nixlore.dev>
References: <157851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157851#issuecomment-1028934930
X-GitHub-Login: hqurve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to the [nix3-search manual](https://nixos.org/manual/nix/unstable/command-ref/new-cli/nix3-search.html), `nix search` only recurses into attribute sets which explicitly set `recurseForDerivations = true`. 

However, in `pkgs/top-level/all-packages.nix`, we set

```
nodePackages_latest = dontRecurseIntoAttrs nodejs_latest.pkgs;

nodePackages = (dontRecurseIntoAttrs nodejs.pkgs).override {
  # It does not work on 16.x: https://github.com/NixOS/nixpkgs/issues/132456
  nodejs = nodejs-14_x;
};

```
which sets the attribute to false. I believe this is done for performance reasons, more specifically

- hydra does not build all nodePackages. For example when I ran `nix-shell -p nodePackages.vue-language-server`, some build operations were done locally.
- Some package sets are not recursed to increase search performance

To work around this, if you know that they package might be in nodePackages, you can search using `nix search nixpkgs#nodePackages vue`.


More info:
- https://github.com/NixOS/nixpkgs/commit/0fa8f6b36ba5f816e4ac31d68e370858007a57b4 
- https://github.com/NixOS/nixpkgs/issues/3594
- https://github.com/NixOS/nixpkgs/issues/30785
- https://github.com/NixOS/nixpkgs/issues/146173
