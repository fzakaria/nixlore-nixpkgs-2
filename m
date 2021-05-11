From: "hlolli" <hlolli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mbp2018-bridge-drv: fix source
Date: Tue, 11 May 2021 07:30:31 +0000
Message-ID: <122542.c837989040@nixpkgs.nixlore.dev>
In-Reply-To: <122542@nixpkgs.nixlore.dev>
References: <122542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122542#issuecomment-837989040
X-GitHub-Login: hlolli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested it and rebooted

```
    extraModulePackages = [
      ....other stuff....
      (pkgs.callPackage (pkgs.fetchurl {url="https://raw.githubusercontent.com/NixOS/nixpkgs/101c75faad269ae9d2bf07d97a21cf3872254f98/pkgs/os-specific/linux/mbp-modules/mbp2018-bridge-drv/default.nix"; sha256="127xj0xgdk86ilk768wiy02znaa7wycwl076iq39rx4d2vljjs6f";}) { kernel = pkgs.linuxPackages_latest.kernel; })
    ];
```

lgtm, it's the same stuff
