From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Broken kernels cannot be "unbroken" with overlays.
Date: Sun, 14 Nov 2021 01:41:33 +0000
Message-ID: <145307.c968187896@nixpkgs.nixlore.dev>
In-Reply-To: <145307@nixpkgs.nixlore.dev>
References: <145307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145307#issuecomment-968187896
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
  boot.kernelPackages = pkgs.linuxPackagesFor (pkgs.linux_5_10.override {
    argsOverride = rec {
      src = pkgs.fetchurl {
        url = "mirror://kernel/linux/kernel/v5.x/linux-${version}.tar.xz";
        sha256 = "sha256-R/zqmWwMAeWKxfhS/Cltd6NJbFUPMDQVL+536Drjj9o=";
      };
      version = "5.12.15";
      modDirVersion = "5.12.15";
    };
  });
```
have you tried something like this ( used my doc-repos script to find it https://github.com/Artturin/nixos-related-things `doc-repos "linux.+override"` )

https://nixos.wiki/wiki/Nixpkgs/Reviewing_changes#Pre-flakes this may work
