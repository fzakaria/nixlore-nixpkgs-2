From: "alecandido" <alecandido@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Infinite recursion while attempting to load
Date: Fri, 19 May 2023 14:08:27 +0000
Message-ID: <232785.c1554638961@nixpkgs.nixlore.dev>
In-Reply-To: <232785@nixpkgs.nixlore.dev>
References: <232785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232785#issuecomment-1554638961
X-GitHub-Login: alecandido
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The one that has been brought today by the installer (i.e. `sh <(curl -L https://nixos.org/nix/install)`):
```json
~ % nix derivation show --experimental-features nix-command $(nix-store --query --deriver $(nix-instantiate --eval --expr '<nixpkgs>'))
warning: The interpretation of store paths arguments ending in `.drv` recently changed. If this command is now failing try again with '/nix/store/48w7693vpcvh9209ka78w4ha7312pb4j-nixpkgs.drv!*'
{
  "/nix/store/48w7693vpcvh9209ka78w4ha7312pb4j-nixpkgs.drv": {
    "args": [],
    "builder": "builtin:unpack-channel",
    "env": {
      "builder": "builtin:unpack-channel",
      "channelName": "nixpkgs",
      "name": "nixpkgs",
      "out": "/nix/store/sq0gp79s1kjhf6ilxfkxsqxasi5znh1c-nixpkgs",
      "preferLocalBuild": "1",
      "src": "/nix/store/43qqfhr631qqbi0k954a6s5ll0dxzkxa-nixexprs.tar.xz",
      "system": "builtin"
    },
    "inputDrvs": {},
    "inputSrcs": [
      "/nix/store/43qqfhr631qqbi0k954a6s5ll0dxzkxa-nixexprs.tar.xz"
    ],
    "name": "nixpkgs",
    "outputs": {
      "out": {
        "path": "/nix/store/sq0gp79s1kjhf6ilxfkxsqxasi5znh1c-nixpkgs"
      }
    },
    "system": "builtin"
  }
}
```
