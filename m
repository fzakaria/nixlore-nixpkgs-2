From: "BeneSim" <BeneSim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networkmanager pulls in gtk3+ by default, can't seem to disable it either
Date: Thu, 04 Sep 2025 06:40:15 +0000
Message-ID: <196067.c3252149863@nixpkgs.nixlore.dev>
In-Reply-To: <196067@nixpkgs.nixlore.dev>
References: <196067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196067#issuecomment-3252149863
X-GitHub-Login: BeneSim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Here is a simple workaround for this issue that I've found. In addition to :
> 
> networking.networkmanager.plugins = lib.mkForce [];
> add:
> 
> nixpkgs.overlays = [(final: prev: { openconnect = null; })];
> It simply removes the `openconnect` package using the overlay mechanism. `networkmanager` ofc needs to be rebuilt. But the resulting package doesn't depend any more on `gtk+`.
> 
> I use it with 24.11.

Seems to have been fixed on master https://github.com/NixOS/nixpkgs/commit/c6eb84310af667b270b4a07095ce955639fbfaf2 . 

Until then you could also directly override the openconnect parameter for the networkmanager package instead of overlaying openconnect globally, e.g.
```nix
nixpkgs.overlays = [(final: prev: { networkmanager = prev.networkmanager.overrde { openconnect = null; }; })];
```
or even go as far and only override the networkmanager package that the networkmanager service will use (i.e. `networking.networkmanager.package = pkgs.networkmanager.override { ... };`)
