From: "acarrico" <acarrico@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Overlay/overriding improvement plan
Date: Tue, 15 Dec 2020 22:23:43 +0000
Message-ID: <99100.c745605832@nixpkgs.nixlore.dev>
In-Reply-To: <99100@nixpkgs.nixlore.dev>
References: <99100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99100#issuecomment-745605832
X-GitHub-Login: acarrico
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ended up here after trying to track down broken haskell overrides. I finally realized that haskellPackages.override is just broken if you use overlays. I'm debating how to work around this now. To test, I just created three overlays (test..nix, test2.nix, test3.nix) with this pattern, but obviously changing the number to 1, 2, and 3 in the corresponding overlay:
```
self: super:
{
  haskellPackages = super.haskellPackages.override  {
    overrides = hself: hsuper: {
      test1-override = "seen";
     };
  };
  test1-overlay = "seen";
}
```
Then I look in the repl:
```
  nix-repl> pkgs.test1-overlay
  "seen"
  nix-repl> pkgs.test2-overlay
  "seen"
  nix-repl> pkgs.test3-overlay
  "seen"
  nix-repl> pkgs.haskellPackages.test1-override
  error: attribute 'test1-override' missing, at (string):1:1
  nix-repl> pkgs.haskellPackages.test2-override
  error: attribute 'test2-override' missing, at (string):1:1
  nix-repl> pkgs.haskellPackages.test3-override
  "seen"
```
Intuitively, all six should be "seen". I'm debating how to work around this (I'm definitely not a nix expert). Does anyone have a patched or alternate override available for Haskell?

This situation is frustrating, because overlays seem like a great way to organize local packages on top of nixpkgs, but it requires robust merging procedures to be in place.

**UPDATE**

To answer my own question, I've realized that I've been through this maze before, and there are a cluster of issues and blog posts addressing this point, with various recommendations for using override/overrides/extend/composeExtensions, most  of which is undocumented. Also, along the way, the existing haskell docs have apparently been pulled from the nixpkgs manual and moved to a spam site. Ugh.

**UPDATE 2**

The definitive answer seems to be in [issue 44718](https://github.com/NixOS/nixpkgs/issues/44718). Here is my test written that way:

```
self: super:
{
  haskellPackages = super.haskellPackages.override (oldArgs: {
    overrides = self.lib.composeExtensions (oldArgs.overrides or (_: _: {}))
      (hself: hsuper: {
        test1-override = "seen";
      });
  });
  test1-overlay = "seen";
}
```
This works, but that issues seems to have been closed without being updating the [documentation](https://nixos.org/manual/nixpkgs/stable/#haskell), which, in any case (as I indicated above) seems to have been removed from the manual. Also, to me this is just boilerplate, I'd love an explanation of what this is actually doing.

Thanks.
