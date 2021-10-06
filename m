From: "m4dc4p" <m4dc4p@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.beautifulsoup4 fails to build on Darwin
Date: Wed, 06 Oct 2021 19:01:17 +0000
Message-ID: <137678.c936915717@nixpkgs.nixlore.dev>
In-Reply-To: <137678@nixpkgs.nixlore.dev>
References: <137678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137678#issuecomment-936915717
X-GitHub-Login: m4dc4p
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After reading about overlays (https://nixos.org/manual/nixpkgs/stable/#chap-overlays), I realized I could use @jupblb's overlay with a `nix-shell` `!#` invocation, by adding it when I imported `<nixpkgs>`.  Long and ugly but it works:
``` bash
#! nix-shell -i python -p "let overlay = self: super: let lib = super.lib; in rec { python38 = super.python38.override { packageOverrides = self: super: { beautifulsoup4 = super.beautifulsoup4.overrideAttrs (old: { propagatedBuildInputs = lib.remove super.lxml old.propagatedBuildInputs; }); }; }; python38Packages = python38.pkgs; }; in with (import <nixpkgs> { overlays = [overlay];}); python38.withPackages (python38Packages: [python38Packages.beautifulsoup4])"
```
formatted, that expressions is:
```nix
let 
  overlay = self: super: 
    let lib = super.lib; 
    in rec { 
      python38 = super.python38.override { 
        packageOverrides = self: super: { 
          beautifulsoup4 = super.beautifulsoup4.overrideAttrs (old: { 
            propagatedBuildInputs = lib.remove super.lxml old.propagatedBuildInputs; 
          }); }; }; python38Packages = python38.pkgs; 
  }; 
in 
  with (import <nixpkgs> { overlays = [overlay];}); 
  python38.withPackages (python38Packages: [python38Packages.beautifulsoup4])
```
Thanks gain @jupblb for your work!
