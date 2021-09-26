From: "cideM" <cideM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Zola doesn't build on my M1 Darwin
Date: Sun, 26 Sep 2021 07:24:04 +0000
Message-ID: <139208.c927249369@nixpkgs.nixlore.dev>
In-Reply-To: <139208@nixpkgs.nixlore.dev>
References: <139208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139208#issuecomment-927249369
X-GitHub-Login: cideM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@0x4A6F works, thanks!

If someone needs this fix right now

```nix
{
  description = "zola";

  inputs.flake-utils.url = "github:numtide/flake-utils";
  inputs.nixpkgs.url = "github:nixos/nixpkgs/staging-next";

  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system:
      let pkgs = import nixpkgs {
        inherit system;
        overlays = [
          (self: super: {
            zola = super.zola.overrideAttrs
              (old: {
                buildInputs = old.buildInputs ++ [ pkgs.libsass ];
              });
          })
        ];
      };
      in
      rec {
        devShell = pkgs.mkShell
          {
            buildInputs = with pkgs; [
              zola
            ];
          };
      }
    );
}
```
