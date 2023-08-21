From: "ic4-y" <ic4-y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Github-desktop broken since update to NixOS 23.05 due to dependency on openssl-1.1.1u
Date: Mon, 21 Aug 2023 17:55:15 +0000
Message-ID: <237944.c1686778535@nixpkgs.nixlore.dev>
In-Reply-To: <237944@nixpkgs.nixlore.dev>
References: <237944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237944#issuecomment-1686778535
X-GitHub-Login: ic4-y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@guruswarupa 

Is it possible you are not getting this from nixpkgs unstable?

Try running this flake with `nix develop` and see if you get github desktop:

```nix
{
  description = "Nix flake for GitHub Desktop";
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/master";

  outputs = { self, nixpkgs }:
    let
      pkgs = import nixpkgs {
        system = "x86_64-linux";
      };
    in
    {
      devShells.x86_64-linux.default = pkgs.mkShell {
        name = "GitHub Desktop";
        nativeBuildInputs = with pkgs; [
          bashInteractive
        ];
        buildInputs = with pkgs; [
          github-desktop
        ];
      };
    };
}
```
