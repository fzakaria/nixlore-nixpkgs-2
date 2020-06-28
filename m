From: "sarahzrf" <sarahzrf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fixed syntax errors in ihaskell wrapper
Date: Sun, 28 Jun 2020 14:11:45 +0000
Message-ID: <91640.c650766114@nixpkgs.nixlore.dev>
In-Reply-To: <91640@nixpkgs.nixlore.dev>
References: <91640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91640#issuecomment-650766114
X-GitHub-Login: sarahzrf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try using `nix-shell` in a directory with the following `shell.nix`:
```nix
{ nixpkgs ? import <nixpkgs> {}, compiler ? "ghc883" }:
let unbreak = nixpkgs.haskell.lib.markUnbroken;
    hs = nixpkgs.haskell.packages.${compiler}.override {overrides = self: super: {
      ihaskell = unbreak super.ihaskell;
      ihaskell-blaze = unbreak super.ihaskell-blaze;
      ihaskell-display = unbreak super.ihaskell-display;
      ihaskell-diagrams = unbreak super.ihaskell-diagrams;
    };};
    packages = hp: with hp; [];
    ihaskell = nixpkgs.ihaskell.override {inherit (hs) ghcWithPackages; inherit packages;};
in nixpkgs.stdenv.mkDerivation {
  name = "env";
  buildInputs = [nixpkgs.glibcLocales ihaskell];
}
```
Then attempt to run `ihaskell-notebook`, and you should see an error like
```
/nix/store/8g24wvk11y9ycly9p2g5xjm98ffzqkpk-ihaskell-with-packages/bin/.ihaskell-notebook-wrapped: line 3: unexpected EOF while looking for matching `"'
/nix/store/8g24wvk11y9ycly9p2g5xjm98ffzqkpk-ihaskell-with-packages/bin/.ihaskell-notebook-wrapped: line 5: syntax error: unexpected end of file
```
