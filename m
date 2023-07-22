From: "ipoupaille" <ipoupaille@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Docker fails to run containers
Date: Sat, 22 Jul 2023 11:18:13 +0000
Message-ID: <244159.c1646560621@nixpkgs.nixlore.dev>
In-Reply-To: <244159@nixpkgs.nixlore.dev>
References: <244159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244159#issuecomment-1646560621
X-GitHub-Login: ipoupaille
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I prefer replacing just docker client with working value like this:
```nix
environment.systemPackages =
    let
      pinnedPkgs = import(pkgs.fetchFromGitHub {
        owner = "NixOS";
        repo = "nixpkgs";
        rev = "b6bbc53029a31f788ffed9ea2d459f0bb0f0fbfc";
        sha256 = "sha256-JVFoTY3rs1uDHbh0llRb1BcTNx26fGSLSiPmjojT+KY=";
      }) { config = config.nixpkgs.config; };
      pinnedDocker = pkgs.runCommand "pinned-docker" {} ''
        mkdir -p $out/bin
        ln -s ${lib.getBin pinnedPkgs.docker}/bin/docker $out/bin/docker
      '';
    in
    [ 
      (pkgs.hiPrio pinnedDocker)
    ];
```
