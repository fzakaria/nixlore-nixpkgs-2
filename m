From: "paveloom" <paveloom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] codon: 0.16.1 -> 0.16.3 + fixes
Date: Sat, 26 Aug 2023 08:47:06 +0000
Message-ID: <241723.c1694231505@nixpkgs.nixlore.dev>
In-Reply-To: <241723@nixpkgs.nixlore.dev>
References: <241723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241723#issuecomment-1694231505
X-GitHub-Login: paveloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fin444 Codon requires [Zlib](https://zlib.net) to be installed. Here's the [same issue](https://github.com/exaloop/codon/issues/441) reported on their issue tracker.

Adding it to the `PATH` should resolve the issue:

```nix
{
  description = "Codon build environment";
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";

  outputs = {
    self,
    nixpkgs,
  }: let
    system = "x86_64-linux";
    pkgs = import nixpkgs {
      inherit system;
      config.allowUnfree = true;
    };
  in {
    devShells.${system}.default = pkgs.mkShell {
      packages = with pkgs; [
        bashInteractive
        codon
        zlib
      ];
    };
  };
}
```

That said, I wonder if I should add `zlib` to `buildInputs`. Testing it...
