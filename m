From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flake.nix: Improve nixosModules.notDetected error location reporting
Date: Tue, 15 Nov 2022 14:43:50 +0000
Message-ID: <194763.c1315410457@nixpkgs.nixlore.dev>
In-Reply-To: <194763@nixpkgs.nixlore.dev>
References: <194763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194763#issuecomment-1315410457
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

getting this error in `nix flake check`
```
$ nix flake check --show-trace
evaluating flake...
warning: unknown flake output 'lib'
warning: unknown flake output 'htmlDocs'
error: module must be a function or an attribute set

       … while checking the NixOS module 'nixosModules.notDetected'

       at /home/artturin/nixgits/my-nixpkgs/flake.nix:59:9:

           58|       nixosModules = {
           59|         notDetected = ./nixos/modules/installer/scan/not-detected.nix;
             |         ^
           60|       };

       … while checking flake output 'nixosModules'

       at /home/artturin/nixgits/my-nixpkgs/flake.nix:58:7:

           57|
           58|       nixosModules = {
             |       ^
           59|         notDetected = ./nixos/modules/installer/scan/not-detected.nix;
```

https://github.com/NixOS/nix/blob/0efc314d4d1add3215810f9034b6041759d5175b/src/nix/flake.cc#L381-L405
