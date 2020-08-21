From: "StevenXL" <StevenXL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: envparse
Date: Fri, 21 Aug 2020 21:12:20 +0000
Message-ID: <95933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95933
X-GitHub-Login: StevenXL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**envparse**
Haskell environmental variable parsing

**Metadata**

* homepage URL:
* source URL: https://github.com/supki/envparse
* license: BSD 2-Clause "Simplified" License
* platforms: cross-platform

Hi folks. I would like to use the `envparse` Haskell package, but the commit at [de5944fb09e9d941fafa35c0f05446af348e7b4d](https://github.com/supki/envparse/commit/de5944fb09e9d941fafa35c0f05446af348e7b4d).

I've pasted my `overlay.nix` file, but with the current file, I get the following error:

```text
[nix-shell:~/Repos/hastory]$ nix-build
building '/nix/store/gp3v8isza6mqpyjr13b2i7wc9r9z3n2p-cabal2nix-envparse.drv'...
installing
error: unable to download '/nix/store/2w93v3qiz7sc3al7gaybkd3qw90flz00-source/envparse': URL using bad/illegal format or missing URL (3)
** need a revision for VCS when the hash is given. skipping.
** need a revision for VCS when the hash is given. skipping.
** need a revision for VCS when the hash is given. skipping.
** need a revision for VCS when the hash is given. skipping.
cabal2nix: user error (Failed to fetch source. Does this source exist? Source {sourceUrl = "/nix/store/2w93v3qiz7sc3al7gaybkd3qw90flz00-source/envparse", sourceRevision = "", sourceHash = Guess "", sourceCabalDir = ""})
builder for '/nix/store/gp3v8isza6mqpyjr13b2i7wc9r9z3n2p-cabal2nix-envparse.drv' failed with exit code 1
error: build of '/nix/store/gp3v8isza6mqpyjr13b2i7wc9r9z3n2p-cabal2nix-envparse.drv' failed
(use '--show-trace' to show detailed location information)
```

```text
final: previous:
with final.haskell.lib;

{
  hastoryPackages =
    let
      hastoryPkg =
        name:
          doBenchmark (
            addBuildDepend (
              failOnAllWarnings (
                disableLibraryProfiling (
                  final.haskellPackages.callCabal2nix name ( final.gitignoreSource ( ../. + "/${name}" ) ) {}
                )
              )
            ) ( final.haskellPackages.autoexporter )
          );
    in
      final.lib.genAttrs [
        "hastory-cli"
        "hastory-cli-data"
        "hastory-data"
        "hastory-data-gen"
        "hastory-path"
        "hastory-server"
        "hastory-server-data"
      ] hastoryPkg;
  haskellPackages =
    previous.haskellPackages.override (
      old:
        {
          overrides =
            final.lib.composeExtensions (
              old.overrides or (_:
            _:
              {})
            ) (
              self: super:
                let
                  # Passwords
                  passwordRepo =
                    final.fetchFromGitHub {
                      owner = "cdepillabout";
                      repo = "password";
                      rev = "26434d4f6888faf8dc36425b20b59f0b5056d7f5";
                      sha256 =
                        "sha256:0kbrw7zcn687h61h574z5k8p7z671whblcrmd6q21gsa2pyrk4ll";
                    };
                  passwordPkg =
                    name:
                      dontCheck (
                        self.callCabal2nix name ( passwordRepo + "/${name}" ) {}
                      );
                  passwordPackages =
                    final.lib.genAttrs [
                      "password"
                      "password-instances"
                    ] passwordPkg;

                  # YamlParse-Applicative
                  yamlparseApplicativeRepo =
                    final.fetchFromGitHub {
                      owner = "NorfairKing";
                      repo = "yamlparse-applicative";
                      rev = "1d381a4cbc9736a2defc916a93cfcf8000ee7e37";
                      sha256 =
                        "sha256:18arsg3qzva8hz4f78a3n5zp639pway90xlvwac67fgv4sl6ivaz";
                    };
                  yamlparseApplicativePkg =
                    name:
                      dontCheck (
                        self.callCabal2nix name ( yamlparseApplicativeRepo + "/${name}" ) {}
                      );
                  yamlparseApplicativePackages =
                    final.lib.genAttrs [
                      "yamlparse-applicative"
                    ] yamlparseApplicativePkg;

                  # envparse
                  envparseRepo =
                    final.fetchFromGitHub {
                      owner = "supki";
                      repo = "envparse";
                      rev = "de5944fb09e9d941fafa35c0f05446af348e7b4d";
                      sha256 =
                        "sha256:0piljyzplj3bjylnxqfl4zpc3vc88i9fjhsj06bk7xj48dv3jg3b";
                    };
                  envparsePkg =
                    name:
                      dontCheck (
                        self.callCabal2nix name ( envparseRepo + "/${name}" ) {}
                      );
                  envparsePackages =
                    final.lib.genAttrs [
                      "envparse"
                    ] envparsePkg;
                in
                  final.hastoryPackages // {
                    # Passwords
                    ghc-byteorder = self.callHackage "ghc-byteorder" "4.11.0.0.10" {};
                  } // passwordPackages // yamlparseApplicativePackages // envparsePackages
            );
        }
    );
}
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/95933
