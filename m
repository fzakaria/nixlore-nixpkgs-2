From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cachix,hercules-ci-{agent,cnix-expr,cnix-store}: bump nix pin to 2_12
Date: Sun, 22 Jan 2023 11:48:35 +0000
Message-ID: <208233.c1399462920@nixpkgs.nixlore.dev>
In-Reply-To: <208233@nixpkgs.nixlore.dev>
References: <208233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208233#issuecomment-1399462920
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I encountered this error when using `nix.override`:
```
  nixpkgs.overlays = [
    (self: super: {
      nixVersions.stable = super.nixVersions.stable.override { withAWS = false; };
    })
  ];
```
Error:
error: attribute `nix_2_12` missing

       at /home/home/works/nixpkgs/pkgs/development/haskell-modules/configuration-nix.nix:886:27:

          885|   hercules-ci-cnix-store = (super.hercules-ci-cnix-store.override { nix = self.hercules-ci-cnix-store.passthru.nixPackage; }).overrideAttrs (_: {
          886|     passthru.nixPackage = pkgs.nixVersions.nix_2_12;
             |                           ^
          887|   });
(use '--show-trace' to show detailed location information)
```

How can I fix error?
