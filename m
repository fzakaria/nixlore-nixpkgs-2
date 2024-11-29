From: "rski" <rski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: staging-next 2023-06-02/coreutils-9.3 broke all builds on nfs for me
Date: Fri, 29 Nov 2024 11:00:15 +0000
Message-ID: <244331.c2507575862@nixpkgs.nixlore.dev>
In-Reply-To: <244331@nixpkgs.nixlore.dev>
References: <244331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244331#issuecomment-2507575862
X-GitHub-Login: rski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like mode is the issue, not ownership.
A more minimal repro, taken from https://github.com/samdroid-apps/nix-articles/blob/master/04-proper-mkderivation.md that doesn't depend on buildGoModule,

```
{
  inputs = {
    # has the fix, disabling mode on cp
    nixpkgs.url = "github:rski/nixpkgs/fdf6a2c96f5865215b185cdd81bcc94dde9c7778";
    nixpkgs2.url = "github:rski/nixpkgs/bdac0fa35d69d2ea454deeb71b0c826aef53886c";
  };

  outputs =
    { nixpkgs, nixpkgs2, ... }:
    let
      pkgs = import nixpkgs { system = "x86_64-linux"; };
      pkgs2 = import nixpkgs2 { system = "x86_64-linux"; };
    in
    {

      packages = {
        mytest = pkgs.stdenv.mkDerivation {
          name = "example-website-content";
          src = pkgs.fetchFromGitHub {
            owner = "jekyll";
            repo = "example";
            rev = "5eb1b902ca3bda6f4b50d4cfcdc7bc0097bac4b7";
            sha256 = "1jw35hmgx2gsaj2ad5f9d9ks4yh601wsxwnb17pmb9j02hl3vgdm";
          };
          installPhase = ''
            # Build the site to the $out directory
                export JEKYLL_ENV=production
          '';
        };
      };
    };
}
```
