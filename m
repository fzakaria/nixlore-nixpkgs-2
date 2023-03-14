From: "gunar" <gunar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ipu6 webcam support
Date: Tue, 14 Mar 2023 01:12:40 +0000
Message-ID: <212799.c1467194785@nixpkgs.nixlore.dev>
In-Reply-To: <212799@nixpkgs.nixlore.dev>
References: <212799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212799#issuecomment-1467194785
X-GitHub-Login: gunar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pardon my ignorance but how would I go about using this? I've written the nix expression below but it doesn't work. Says `kernelPackages` not found.


```nix
  boot.extraModulePackages = let 
    unstable = import (builtins.fetchTarball "https://github.com/NixOS/nixpkgs/archive/nixos-unstable.tar.gz") {
      config = config.nixpkgs.config;
    }; 
  in with unstable.boot.kernelPackages; [
    ipu6-drivers
    ivsc-driver
  ];
```
