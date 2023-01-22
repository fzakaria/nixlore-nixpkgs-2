From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cachix,hercules-ci-{agent,cnix-expr,cnix-store}: bump nix pin to 2_12
Date: Sun, 22 Jan 2023 20:33:59 +0000
Message-ID: <208233.c1399600299@nixpkgs.nixlore.dev>
In-Reply-To: <208233@nixpkgs.nixlore.dev>
References: <208233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208233#issuecomment-1399600299
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I now have this variant:
```
  nixpkgs.overlays = [
    (self: super: {
      cachix = super.cachix.override {
        nix = pkgs.haskellPackages.hercules-ci-cnix-store.passthru.nixPackage.override { withAWS = false; };
      };
      nix = super.nix.override { withAWS = false; };
    })
  ];
```
When change the nix version to 2.13 cachix builds with nix version 2.12. I couldn't making a simpler variant of it.
