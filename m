From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib: Add find and findSuffix to lib.filesystem
Date: Sat, 12 Nov 2022 07:52:50 +0000
Message-ID: <188354.c1312402501@nixpkgs.nixlore.dev>
In-Reply-To: <188354@nixpkgs.nixlore.dev>
References: <188354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188354#issuecomment-1312402501
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@infinisil @roberth Is there anything stopping this from getting merged in its current state? I have a cool use case for my own config that I'd like to start using without having to define `findSuffix` inline.

In `nixosModules` in a `flake.nix` for example:

```nix
    nixosModules = let
      findSuffix = suffix: dir: (builtins.filter
        (x: (nixpkgs.lib.hasSuffix suffix (toString x)))
          (nixpkgs.lib.filesystem.listFilesRecursive dir)
      );
      allNixFiles = findSuffix ".nix" ./modules;
      allModuleNames = map (nixpkgs.lib.removeSuffix ".nix") (map baseNameOf allNixFiles);
    in listToAttrs (zipListsWith (x: y: nameValuePair x (import y)) allModuleNames allNixFiles);
```

Each `.nix` file in the folder `./modules` is assumed to be a module and will be added to `nixosModules`. The name of the module will be inherited from the filename without the `.nix` suffix. So if  `./modules/bluetooth.nix` exists then it will create `nixosModules.bluetooth`. The simplicity of this code relies on `findSuffix`.
