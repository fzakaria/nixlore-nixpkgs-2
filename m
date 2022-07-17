From: "aleeusgr" <aleeusgr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: flake check mentions cabal2nix in its error message
Date: Sun, 17 Jul 2022 13:54:36 +0000
Message-ID: <181855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181855
X-GitHub-Login: aleeusgr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am writing a unit test for the experimental cli.
I need to run HelloWorld.hs.
running `nix flake check` produces:
`error: a 'aarch64-linux' with features {} is required to build cabal2nix, but I am a 'x86_64-linux' with features {benchmark, big-parallel, kvm, nixos-test}
`
Do you have any thoughts on debuggin this error?
Thank you

I use this flake:
```
# https://magnus.therning.org/2022-03-13-simple-nix-flake-for-haskell-development.html 
{
  inputs = {
    #nixpkgs.url = "github:nixos/nixpkgs";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system:
      with nixpkgs.legacyPackages.${system};
      let
        t = lib.trivial;
        hl = haskell.lib;

        name = "project-name";

        project = devTools: # [1]
          let addBuildTools = (t.flip hl.addBuildTools) devTools;
          in haskellPackages.developPackage {
            root = lib.sourceFilesBySuffices ./. [ ".cabal" ".hs" ];
            name = name;
            returnShellEnv = !(devTools == [ ]); # [2]

            modifier = (t.flip t.pipe) [
              addBuildTools
              hl.dontHaddock
              hl.enableStaticLibraries
              hl.justStaticExecutables
              hl.disableLibraryProfiling
              hl.disableExecutableProfiling
            ];
          };

      in {
        packages.pkg = project [ ]; # [3]

        defaultPackage = self.packages.${system}.pkg;

        #warning: flake output attribute 'devShell' is deprecated; use 'devShells.<system>.default' instead
        devShell = project (with haskellPackages; [ # [4]
          cabal-fmt
          cabal-install
          haskell-language-server
          hlint
        ]);
      });
}
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/181855
