From: "ramirez7" <ramirez7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Allow callCabal2nix callers to tweak its source filtering
Date: Thu, 28 Sep 2023 01:43:22 +0000
Message-ID: <257730.c1738321919@nixpkgs.nixlore.dev>
In-Reply-To: <257730@nixpkgs.nixlore.dev>
References: <257730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257730#issuecomment-1738321919
X-GitHub-Login: ramirez7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cdepillabout I've incorporated your feedback:

- I've extended `callCabal2nixWithOptions` in a backwards compatible way.
  - Goes to show that using an attrset in general is a good default. It's a similar philosophy to JSON APIs always taking/returning objects instead of raw strings.
- I use a more general `srcModifier` arg now.
- I also wrote it in such a way that we still get attrset arg checking, which is nice.
- I've updated my repro MR to use it. It still works great!

re: whether this should be in upstream vs not:

- I considered writing my own `callCabal2nix` but it felt like I was just copying the guts of this function. And it wasn't obvious that using the lower-level things was correct. So I preferred calling a proper library function.
  - Would I have to just write my own wrapper around this?
```nix
let expr = self.haskellSrc2nix {
          inherit name extraCabal2nixOptions;
          src = if pkgs.lib.canCleanSource src
                  then pkgs.lib.cleanSourceWith { inherit src filter; }
                else src;
        };
in overrideCabal (orig: {
  inherit src;
}) (callPackageKeepDeriver expr args);
```
- While this is somewhat niche, I think if `callCabal2nix` is going to support `package.yaml`, it has to make an effort to actually support the format fully. YAML includes are one attraction of `package.yaml`, so I think nixpkgs having a somewhat easy way to support them (without writing your own `callCabal2nix`) would be nice.
