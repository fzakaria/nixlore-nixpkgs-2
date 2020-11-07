From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-lib: Create flipped version of haskell-lib
Date: Sat, 07 Nov 2020 06:36:59 +0000
Message-ID: <100732.c723400322@nixpkgs.nixlore.dev>
In-Reply-To: <100732@nixpkgs.nixlore.dev>
References: <100732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100732#issuecomment-723400322
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An example from nixpkgs (haskell-updates branch atm), although it's a bit longer I think it's much easier to see what's going on

```nix
{
  update-nix-fetchgit = let deps = [ pkgs.git pkgs.nix pkgs.nix-prefetch-git ];
  in generateOptparseApplicativeCompletion "update-nix-fetchgit" (overrideCabal
    (addTestToolDepends (super.update-nix-fetchgit.overrideScope (self: super: {
      optparse-generic = self.optparse-generic_1_4_4;
      optparse-applicative = self.optparse-applicative_0_16_0_0;
    })) deps) (drv: {
      buildTools = drv.buildTools or [ ] ++ [ pkgs.makeWrapper ];
      postInstall = drv.postInstall or "" + ''
        wrapProgram "$out/bin/update-nix-fetchgit" --prefix 'PATH' ':' "${
          pkgs.lib.makeBinPath deps
        }"
      '';
    }));

  # With flipped functions
  update-nix-fetchgit = let
    deps = [ pkgs.git pkgs.nix pkgs.nix-prefetch-git ];
    compose = foldr (f: g: x: f (g x)) (x: x);
  in compose [
    (generateOptparseApplicativeCompletion "update-nix-fetchgit")
    (addTestToolDepends deps)
    (overrideCabal (drv: {
      buildTools = drv.buildTools or [] ++ [ pkgs.makeWrapper ];
      postInstall = drv.postInstall or "" + ''
        wrapProgram "$out/bin/update-nix-fetchgit" --prefix 'PATH' ':' "${
          pkgs.lib.makeBinPath deps
        }"
      '';
    }))
    (drv:
      drv.overrideScope (self: super: {
        optparse-generic = self.optparse-generic_1_4_4;
        optparse-applicative = self.optparse-applicative_0_16_0_0;
      })
    )
  ] super.update-nix-fetchgit;
}
```
