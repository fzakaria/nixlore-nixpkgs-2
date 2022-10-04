From: "tom-hodgson" <tom-hodgson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell language server fails to build on aarch64-darwin
Date: Tue, 04 Oct 2022 17:22:51 +0000
Message-ID: <194367.c1267321851@nixpkgs.nixlore.dev>
In-Reply-To: <194367@nixpkgs.nixlore.dev>
References: <194367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/194367#issuecomment-1267321851
X-GitHub-Login: tom-hodgson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I struggled a bit getting a compatible GHC with the one HSL was built with, I could get the versions to match but I was getting 'GHC ABIs don't match!' error. 

I'm also using haskell.nix which made it harder because all I should have in my nix file is:

```nix
   hsl = haskell.tool ghcVersion "haskell-language-server" "latest";
```

In the end, I used a global overlay. I added `/Users/me/.config/nix/overlays/default.nix` with the following contents:

```nix
self: super: 
let 
   disableCabalFlag = super.haskell.lib.disableCabalFlag;
   hsl1 = super.haskell-language-server.override  {
      hls-fourmolu-plugin = null;
      hls-ormolu-plugin = null;
    };
   hsl2 = disableCabalFlag hsl1 "fourmolu";
   hsl = disableCabalFlag hsl2 "ormolu";
in
{
 haskell-language-server = hsl;
}
```

Then updated my nix path

```
export NIX_PATH=$NIX_PATH:nixpkgs-overlays=/Users/me/.config/nix/overlays
```

and for the first time I'm running haskell language server natively on my M1. Thanks to everyone involved.
