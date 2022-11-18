From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fix splicing in overrideAttrs
Date: Fri, 18 Nov 2022 11:55:53 +0000
Message-ID: <201734.r1185972282@nixpkgs.nixlore.dev>
In-Reply-To: <201734@nixpkgs.nixlore.dev>
References: <201734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201734#pullrequestreview-1185972282
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The root cause of the problem is doing `//` on an attrset that is supposed to be modified with `.overrideAttrs` instead.
This happens here: https://github.com/NixOS/nixpkgs/blob/cf01bae30b2fb933536f620c7f444b1d7c9181ac/pkgs/top-level/splice.nix#L50-L52

What this code should do instead, is `overrideAttrs` with `passthru.__spliced`. That way the splicing is preserved, but broken, because `overrideAttrs` doesn't implement your logic yet. For this, we need to make `overrideAttrs` overridable. You may cherry-pick https://github.com/hercules-ci/nixpkgs/commit/43c8b43f808f48fd5600afcad5503eaeaf6d71b7 for that. Here's a crude example showing that splicing can be made to work:

```nix
{ pkgs ? import ./. { }, ... }:
rec {
  inherit pkgs;
  inherit (pkgs) lib;

  addEntangled = origOverrideAttrs: f:
    origOverrideAttrs (
      lib.composeExtensions f (self: super: {
        passthru = super.passthru // {
          entangled = super.passthru.entangled.overrideAttrs f;
          overrideAttrs = addEntangled self.overrideAttrs;
        };
      })
    );

  entangle = pkg1: pkg2: pkg1.overrideAttrs (self: super: {
    passthru = super.passthru // {
      entangled = pkg2;
      overrideAttrs = addEntangled self.overrideAttrs;
    };
  });

  example = entangle pkgs.hello pkgs.figlet;

  overrides1 = example.overrideAttrs (self: super: { pname = "a-better-${super.pname}"; });

  repeatedOverrides = overrides1.overrideAttrs (self: super: { pname = "${super.pname}-with-blackjack"; });

  test =
    assert repeatedOverrides.pname == "a-better-hello-with-blackjack";
    assert repeatedOverrides.entangled.pname == "a-better-figlet-with-blackjack";
    "ok";
}
```
