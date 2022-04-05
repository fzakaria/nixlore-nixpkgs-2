From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: overriding haskellPackages.cairo in overlay can lead to infinite loops
Date: Tue, 05 Apr 2022 10:40:17 +0000
Message-ID: <166004.c1088543816@nixpkgs.nixlore.dev>
In-Reply-To: <166004@nixpkgs.nixlore.dev>
References: <166004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166004#issuecomment-1088543816
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This happens because `haskellPackages`, like all sub package sets in nixpkgs, uses a scoped `callPackage` where the attribute from the inner scope (`haskellPackages`) will take precedence over the attribute from the outer scope (`pkgs`).

In cases where the inner scope would take precedence, but something from the outer scope is needed, it needs to be specified manually by passing explicit `args` to `callPackage` (in the case of `hackage-packages.nix` these can be generated).

Your example would need to be adjusted like this:

```nix
          hfinal: hprev: 
          let 
            gk2hs-src = pkgs.fetchzip {
               url = "https://github.com/teto/gtk2hs/archive/298e46920d850b450d10ceddd432fdcc106a7df4.tar.gz";
               sha256 = "sha256-bWnP7MpV10N/TqQVvS3cfRr7RG7pAR0FqPgerpwfzX4=";
           };
           in {
          gtk2hs-buildtools = hfinal.callCabal2nix "gtk2hs-buildtools" "${gtk2hs-src}/tools" { inherit (pkgs) cairo; };
           cairo = hfinal.callCabal2nix "cairo" "${gtk2hs-src}/cairo"  {};
```

I don't think this is an issue / bug per se, as it is just a necessary problem with the way nixpkgs' scopes are designed. “Fixing” this would mean introducing an interface alien to nixpkgs which I'd like to avoid – `haskellPackages` has enough specific quirks as it is already.
