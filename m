From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: create-elm-app: error when trying to start development server
Date: Sun, 08 Jan 2023 12:39:42 +0000
Message-ID: <209668.c1374826589@nixpkgs.nixlore.dev>
In-Reply-To: <209668@nixpkgs.nixlore.dev>
References: <209668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/209668#issuecomment-1374826589
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sephii does adding `NODE_OPTIONS = "--openssl-legacy-provider"` to the shell fix this issue for you?

something like

```nix
{
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/release-22.11";
  outputs = { self, nixpkgs }: let
    pkgs = import nixpkgs { system = "x86_64-linux"; };
  in {
    devShell.x86_64-linux = pkgs.mkShell {
      packages = [
        pkgs.elmPackages.elm
        pkgs.elmPackages.create-elm-app
      ];
      NODE_OPTIONS = "--openssl-legacy-provider";
    };
  };
}
```
