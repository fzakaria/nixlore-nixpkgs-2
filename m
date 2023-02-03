From: "erooke" <erooke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Providing Nix / TeXLive dependencies with a custom LaTeX package
Date: Fri, 03 Feb 2023 06:30:41 +0000
Message-ID: <213632.c1415116903@nixpkgs.nixlore.dev>
In-Reply-To: <213632@nixpkgs.nixlore.dev>
References: <213632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213632#issuecomment-1415116903
X-GitHub-Login: erooke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I hit the same stumbling block, a couple hours later I have a solution which seems to be working. So `texlive.combine` is expecting a set with the attribute `pkgs: [derivation]` the problem is this pkgs attribute has to refer to the derivation itself for this to all work. It looks like nix uses a recursive thing in [`mkDerivation`](https://nixos.org/manual/nixpkgs/stable/#mkderivation-recursive-attributes) to get that to happen. So the final diddy I ended up on was this:
```nix
{pkgs}:
with pkgs; let
  pkg = stdenv.mkDerivation (finalAttrs: {
    name = "uiowa-thesis";

    # texlive.combine expects these I think?
    pname = finalAttrs.name;
    tlType = "run";

    src = fetchFromGitHub {
      owner = "uiowa-mgb";
      repo = "uiowa-thesis";
      rev = "ab2bb48";
      sha256 = "5L0+0ykenZGYLZq9/iG2A3Ym8VvkD28ElghgYETOTEc=";
    };

    phases = ["installPhase"];

    passthru.pkgs = with texlive;
      lib.lists.foldr (a: b: a.pkgs ++ b) [pkg] [
        memoir
        biber
        biblatex
      ];

    installPhase = ''
      mkdir -p $out/tex/latex/
      cp -t $out/tex/latex/ $src/uiowa-thesis.cls
    '';
  });
in
  pkg

```
you then can call this like so:
```nix
{
  description = "A very basic flake";

  outputs = {
    self,
    nixpkgs,
    rooke,
  }: let
    system = "x86_64-linux";
    pkgs = nixpkgs.legacyPackages.${system};
    tex =
      pkgs.texlive.combine {
        inherit (pkgs.texlive) scheme-medium;
        uiowa-thesis = rooke.packages.${system}.uiowa-thesis;
      } ;
  in {
    formatter.${system} = pkgs.alejandra;

    devShells.${system}.default = pkgs.mkShell {
      buildInputs = [
        tex
      ];
    };
  };
}
```
I have no idea what I'm doing so there may be a cleaner or more idiomatic way of doing this?
