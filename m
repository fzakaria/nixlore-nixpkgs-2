From: "vikanezrimaya" <vikanezrimaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs.config.allowUnfreePredicate does not work with flakes
Date: Wed, 31 Mar 2021 17:10:08 +0000
Message-ID: <118115.c811260320@nixpkgs.nixlore.dev>
In-Reply-To: <118115@nixpkgs.nixlore.dev>
References: <118115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118115#issuecomment-811260320
X-GitHub-Login: vikanezrimaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I see. You're setting `pkgs` in a call to nixosSystem, which overrides the config. Solution: use modules inside NixOS to actually configure Nixpkgs. Remove the `pkgs` argument in the call to `nixosSystem` and use the following in your `configuration.nix`:

```nix
{ config, pkgs, lib, nixpkgs-nixos-20-09, ... }: let
  stable-overlay = (self: super: let
    pkgs-nixos-20-09 = import nixpkgs-nixos-20-09 config.nixpkgs;
  in {
    # inherit (pkgs-nixos-20-09) openssl openssh;
    inherit (pkgs-nixos-20-09) sudo;
    inherit (pkgs-nixos-20-09) chromium chromiumBeta chromiumDev ungoogled-chromium;
    inherit (pkgs-nixos-20-09) firefoxPackages;
    inherit (pkgs-nixos-20-09) nix nixStable nixUnstable nixFlakes;
  });
in {
  nixpkgs.overlays = [ stable-overlay ];
}
```

Please report if this fixes your problem (it should, but I haven't tested if this fully evaluates properly!)
