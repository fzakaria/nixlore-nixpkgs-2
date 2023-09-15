From: "skaphi" <skaphi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pre-commit clobbers python311 PYTHONPATH entries with references to python310 packages
Date: Fri, 15 Sep 2023 20:54:36 +0000
Message-ID: <223275.c1721854702@nixpkgs.nixlore.dev>
In-Reply-To: <223275@nixpkgs.nixlore.dev>
References: <223275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223275#issuecomment-1721854702
X-GitHub-Login: skaphi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get a similar error using `nix develop` on this flake

```
{
  inputs.nixpkgs.url = "nixpkgs/nixos-23.05";

  outputs = { self, nixpkgs }:
    let
      x86_pkgs = nixpkgs.legacyPackages."x86_64-linux";
    in
    {
      devShells."x86_64-linux" = {
        default = x86_pkgs.mkShell {
          packages = with x86_pkgs; [
            black
            python311
          ];
        };
      };
    };
}
```

```
$ python3
Python 3.10.12 (main, Jun  6 2023, 22:43:10) [GCC 12.2.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> 
```

Weirdly, I cannot reproduce it with `nix-shell -p python311 black`
