From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: allowUnfree is broken
Date: Sat, 14 May 2022 09:58:24 +0000
Message-ID: <171810.c1126683098@nixpkgs.nixlore.dev>
In-Reply-To: <171810@nixpkgs.nixlore.dev>
References: <171810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171810#issuecomment-1126683098
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like the change also caused issues with `flake-utils-plus`, this fails now:
```nix
{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/1c49b81263858c69b932da05ae63a7767b308e74";
    utils.url = "github:gytis-ivaskevicius/flake-utils-plus/v1.3.1";
  };

  outputs = inputs@{ self, utils, ... }: utils.lib.mkFlake {
    inherit self inputs;

    hosts.default.modules = [
      ({ pkgs, ... }: {
        environment.systemPackages = [ pkgs.discord ];
        nixpkgs.config.allowUnfree = true;
      })
    ];
  };
}
```
