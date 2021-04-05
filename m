From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs.config.allowUnfreePredicate does not work with flakes
Date: Mon, 05 Apr 2021 20:39:59 +0000
Message-ID: <118115.c813636466@nixpkgs.nixlore.dev>
In-Reply-To: <118115@nixpkgs.nixlore.dev>
References: <118115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118115#issuecomment-813636466
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, if the lines about `pkgs-nixos-20-09` is imported as
```Nix
{ config, pkgs , system, lib, ... }: let
  pkgs-nixos-20-09 = import nixpkgs-20-09 { inherit system; };
  # ...
in {
  # ...
}
```

`nixos-rebuild` will complain
```
error: attribute 'system' missing
```
