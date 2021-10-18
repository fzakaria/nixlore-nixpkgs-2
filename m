From: "fedoranvar" <fedoranvar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nnn fm plugins and icons feature
Date: Mon, 18 Oct 2021 05:15:40 +0000
Message-ID: <99822.c945372660@nixpkgs.nixlore.dev>
In-Reply-To: <99822@nixpkgs.nixlore.dev>
References: <99822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99822#issuecomment-945372660
X-GitHub-Login: fedoranvar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've recompiled nnn with icons, by using unstable branch and overriding nnn-package:
```nix
# <...>

environment.systemPackages = with pkgs;
    let
      unstable = import (fetchTarball https://nixos.org/channels/nixos-unstab  unstable = import (fetchTarball https://nixos.org/channels/nixos-unstable/nixexprs.tar.xz) { config = config.nixpkgs.config; };
    in
      [
        (unstable.nnn.override { withNerdIcons = true; })
     ]
     
# <..>
```
