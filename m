From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Allow callCabal2nix callers to tweak its source filtering
Date: Wed, 27 Sep 2023 23:42:52 +0000
Message-ID: <257730.c1738246854@nixpkgs.nixlore.dev>
In-Reply-To: <257730@nixpkgs.nixlore.dev>
References: <257730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257730#issuecomment-1738246854
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A couple random thoughts:

- I've run into https://github.com/NixOS/nixpkgs/issues/256769 as well, and it is somewhat annoying to work around.  However, it seems like a relatively(?) niche problem, and just defining your own `callCabal2nix` function is pretty straightforward.

- I don't know how I feel about adding another `callCabal2nix` variation.  If we did want to add this additional functionality, I'd instead make the argument that we should change `callCabal2nixWithOptions` to dynamically check whether its 3rd argument is a string or a attr set, and execute differently depending on which it is passed.  If it is a string, then it can just do the same as it currently does (in "backward-compat mode").  If it is an attr set, then we can add more configuration options, similar to as you've done in this PR.

- Instead of `extraSrcFilter`, I'd suggest just having a generic `srcModifier` argument:

    ```nix
    callCabal2nixWithOptions = name: src: {extraCabal2nixOptions ? "", srcModifier ? null}: args:
      let
        filter = path: type:
                   pkgs.lib.hasSuffix ".cabal" path ||
                   baseNameOf path == "package.yaml";
                   baseNameOf path == "package.yaml" ||
                   extraSrcFilter path type;
        defaultSrc =
          if pkgs.lib.canCleanSource src
          then pkgs.lib.cleanSourceWith { inherit src filter; }
          else src;
        expr = self.haskellSrc2nix {
          inherit name extraCabal2nixOptions;
          src = if srcModifier == null then defaultSrc else srcModifier src;
        };
      in overrideCabal (orig: {
           inherit src;
         }) (callPackageKeepDeriver expr args);
    ```
