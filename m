From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: multiple windows of nemo closing together, turns out to be crashed
Date: Tue, 07 Feb 2023 14:40:53 +0000
Message-ID: <212740.c1420887030@nixpkgs.nixlore.dev>
In-Reply-To: <212740@nixpkgs.nixlore.dev>
References: <212740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212740#issuecomment-1420887030
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 

I've included 

```nix
{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    gdb
    glib
  ];

  environment.enableDebugInfo = true;

  nixpkgs.overlays = [
    (final: prev: {
      cinnamon = prev.cinnamon.overrideScope' (cfinal: cprev: {
        nemo = cprev.nemo.overrideAttrs (attrs: {
          separateDebugInfo = true;
        });
      });
    })
  ];
}
```
in my nixos configuration, and installed [cinnamon.nemo-with-extensions](https://search.nixos.org/packages?channel=unstable&from=0&size=50&sort=relevance&type=packages&query=nemo) with home manager (home manager as a module of nixos). This rebuilds nemo (I saw it) when applying config.
