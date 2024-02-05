From: "Pascal-Vtx" <Pascal-Vtx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lxc-container: Why is "LoadCredential=" overwritten
Date: Mon, 05 Feb 2024 21:21:03 +0000
Message-ID: <260670.c1928115282@nixpkgs.nixlore.dev>
In-Reply-To: <260670@nixpkgs.nixlore.dev>
References: <260670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260670#issuecomment-1928115282
X-GitHub-Login: Pascal-Vtx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,  I drop here my  'quick and dirty' solution for removing the LoadCredential override in lxc containers (**for nixos 23.11**)
if it can be useful to someone encountering this issue ...

```nix
imports = [
    ## Quick and dirty fix for https://github.com/NixOS/nixpkgs/issues/260670
    # "${toString modulesPath}/virtualisation/lxc-container.nix"
    (builtins.toFile "lxc-container.nix" (builtins.replaceStrings
      [ "LoadCredential=" "./lxc-instance-common.nix" ]
      [ "#LoadCredential=" "${toString modulesPath}/virtualisation/lxc-instance-common.nix" ]
      (builtins.readFile "${toString modulesPath}/virtualisation/lxc-container.nix")))
  ];
```
