From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fishPlugins: create scope and add some plugins
Date: Tue, 29 Dec 2020 17:35:09 +0000
Message-ID: <107834.c752176035@nixpkgs.nixlore.dev>
In-Reply-To: <107834@nixpkgs.nixlore.dev>
References: <107834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107834#issuecomment-752176035
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm using fish enabled through home-manager's programs.fish.enable and adding the packages to home.packages is enough for them to be detected.

Uhm, I don't use home-manager, so I tried:
```
nix-shell -I nixpkgs=/path/to/nixpkgs --pure -p fish fishPlugins.fish-foreign-env -- run fish
```
but `fenv` is not available. Similarly, when I try a NixOS VM with:
```
nix-build -E '(import ./nixos { 
  configuration = { pkgs,... }: { 
    users.users.root.password = "root";
    programs.fish.enable = true;
    environment.systemPackages = with pkgs; [ fishPlugins.pure fishPlugins.fish-foreign-env ];
  }; }).vm'
```
