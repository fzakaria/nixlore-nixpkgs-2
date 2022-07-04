From: "nyarla" <nyarla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: yabridge-3.8.1 fails to build
Date: Mon, 04 Jul 2022 07:41:05 +0000
Message-ID: <179724.c1173464340@nixpkgs.nixlore.dev>
In-Reply-To: <179724@nixpkgs.nixlore.dev>
References: <179724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179724#issuecomment-1173464340
X-GitHub-Login: nyarla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This problem is incompatible version of boost.

yabridge 3.8.1 can compile with boost175 in my environment, but it can't build with latest version.

I use this workaround for this issue:

```nix
    yabridge = pkgs.yabridge.override {
      # temporary fix for 3.8.1
      boost = pkgs.boost175;
      pkgsi686Linux = {
        boost = pkgs.pkgsi686Linux.boost175;
        xorg.libxcb = pkgs.pkgsi686Linux.xorg.libxcb;
      };
    };
```
