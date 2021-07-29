From: "vikanezrimaya" <vikanezrimaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/virtualisation/containerd: do not wipe runtime directory on restart or stop
Date: Thu, 29 Jul 2021 16:16:58 +0000
Message-ID: <131966.r718291216@nixpkgs.nixlore.dev>
In-Reply-To: <131966@nixpkgs.nixlore.dev>
References: <131966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131966#pullrequestreview-718291216
X-GitHub-Login: vikanezrimaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Works as intended.

```nix
{ pkgs ? import (builtins.getFlake "github:ArctarusLimited/nixpkgs/fix/containerd-restart") {} }:
(pkgs.nixos ({ pkgs, lib, modulesPath, ... }: {
  imports = [ (modulesPath + "/virtualisation/qemu-vm.nix") ];
  virtualisation.containerd.enable = true;
  virtualisation.memorySize = "1024M";
  users.users.root.password = "swordfish";
})).config.system.build.vm
```

Reviewed-by: vikanezrimaya <vikanezrimaya@users.noreply.github.com>
