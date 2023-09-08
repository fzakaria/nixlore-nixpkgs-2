From: "AsterLenas" <AsterLenas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python-3.10-qtile-0.22.1
Date: Fri, 08 Sep 2023 12:33:16 +0000
Message-ID: <252769.c1711598740@nixpkgs.nixlore.dev>
In-Reply-To: <252769@nixpkgs.nixlore.dev>
References: <252769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/252769#issuecomment-1711598740
X-GitHub-Login: AsterLenas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Worked like a charm
a non flake solution if someone is as un-flake as I

`nix-channel --add https://nixos.org/channels/nixos-23.05 stable`
```nix
nixpkgs.config = {
  packageOverrides = pkgs: {
    stable = import <stable> {
      config = config.nixpkgs.config;
    };
  };
};

services.xserver.windowManager.qtile = {
  enable = true;
  package = pkgs.stable.qtile;
};
```
