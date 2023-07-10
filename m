From: "x10an14" <x10an14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam fails to launch on unstable
Date: Mon, 10 Jul 2023 19:52:13 +0000
Message-ID: <238101.c1629632288@nixpkgs.nixlore.dev>
In-Reply-To: <238101@nixpkgs.nixlore.dev>
References: <238101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/238101#issuecomment-1629632288
X-GitHub-Login: x10an14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @soupglasses 
> ```nix
>   programs.steam = {
>     enable = true;
>     package = pkgs.steam.override {
>    extraLibraries = p: with p; [
>      (lib.getLib networkmanager)
>    ];
>  };
>   };
> ```

This has no effect for me? Seems like there's nothing to be fetched w/`getLib`...
```nix
nix-repl> pkgs = nixosConfigurations.home-desktop.pkgs
nix-repl> lib = inputs.nixpkgs.lib
nix-repl> pkgs.networkmanager
«derivation /nix/store/5cijg04a6ndsh3240ikimbl6fb8bx5yr-networkmanager-1.42.6.drv»
lib.getLib pkgs.networkmanager
«derivation /nix/store/5cijg04a6ndsh3240ikimbl6fb8bx5yr-networkmanager-1.42.6.drv»
```

Edit: Nor can I see any `lib` outputs on `pkgs.networkmanager` inside of `nixpkgs` source, but I may be missing something.
