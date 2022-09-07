From: "IllustratedMan-code" <IllustratedMan-code@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bash not found when running nextflow project in NixOs
Date: Wed, 07 Sep 2022 17:56:43 +0000
Message-ID: <188221.c1239705807@nixpkgs.nixlore.dev>
In-Reply-To: <188221@nixpkgs.nixlore.dev>
References: <188221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188221#issuecomment-1239705807
X-GitHub-Login: IllustratedMan-code
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I went ahead and build a FHS User environment using this flake:

```nix
{
    inputs = {};
    outputs = {self, nixpkgs, ...}:
    let
        system = "x86_64-linux";
        pkgs = import nixpkgs{inherit system;};
    in
    {
        devShells.${system}.default = with pkgs; (pkgs.buildFHSUserEnv {
            name = "nextflow";
            targetPkgs = pkgs: [pkgs.openjdk];
        }).env;
    };

}
```

run `nix develop` and you can just run nextflow like normal.
