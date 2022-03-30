From: "putchar" <putchar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: regression: tianocore/edk2 (ovmf uefi) update breaks qemu/kvm vm's
Date: Wed, 30 Mar 2022 19:22:08 +0000
Message-ID: <164064.c1083535060@nixpkgs.nixlore.dev>
In-Reply-To: <164064@nixpkgs.nixlore.dev>
References: <164064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/164064#issuecomment-1083535060
X-GitHub-Login: putchar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i can confirm my machines works with the following declarative configuration
```nix
    virtualisation = {
      libvirtd = {
        enable = true;
        qemu = {
          ovmf.enable = true;
          ## as of now, with nixpkgs-unstable,
          ## when i use OVMFFull it doesn't work anymore
          #ovmf.package = pkgs.OVMFFull;
          swtpm.enable = true;
        };
      };
    };
```

When I use OVMFFull package it is broken
