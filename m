From: "rome-user" <rome-user@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rancher Desktop : Provides container management and Kubernetes on the desktop.
Date: Mon, 22 Apr 2024 08:18:21 +0000
Message-ID: <196440.c2068777038@nixpkgs.nixlore.dev>
In-Reply-To: <196440@nixpkgs.nixlore.dev>
References: <196440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196440#issuecomment-2068777038
X-GitHub-Login: rome-user
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @rossabaker 

I am interested in installing the package in your site via home-manager, but I am unsure how to proceed. Can you provide a hint? I failed to find relevant documentation for this.

Thanks

---

EDIT: I managed to install this package by downloading the snippet to a file `rancher.nix` then editing my `home.nix` like so.

```nix
{ config, pkgs, ... }:

let
  rancher-desktop = (pkgs.callPackage ./rancher.nix {});
in
{
  home.pkgs = [
    rancher-desktop
    # ...
  ];
  # ...
}
```

I am not sure if this is the proper way to install, but it seems to work.
