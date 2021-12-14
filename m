From: "jyooru" <jyooru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request: tailwindcss cli
Date: Tue, 14 Dec 2021 12:50:03 +0000
Message-ID: <149333.c993507181@nixpkgs.nixlore.dev>
In-Reply-To: <149333@nixpkgs.nixlore.dev>
References: <149333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/149333#issuecomment-993507181
X-GitHub-Login: jyooru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, I just got the package working in a devShell (with flakes):

```nix
# flake.nix

{
  description = "Website development environment";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixpkgs-unstable";
    flake-utils.url = "github:numtide/flake-utils";
    flake-utils.inputs.nixpkgs.follows = "nixpkgs";
  };

  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system:
      let pkgs = import nixpkgs { inherit system; }; in
      {
        devShell = pkgs.mkShell {
          packages = (with pkgs; [ nodejs ])
            ++ (with pkgs.nodePackages; [ prettier tailwindcss ]);
        };
      }
    );
}
```

![2021-12-14-224839_651x287_scrot](https://user-images.githubusercontent.com/63786778/146001315-8796b7f8-d85a-4f2e-958c-06027db3dcca.png)
