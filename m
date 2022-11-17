From: "pshirshov" <pshirshov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: regression: tianocore/edk2 (ovmf uefi) update breaks qemu/kvm vm's
Date: Thu, 17 Nov 2022 15:59:12 +0000
Message-ID: <164064.c1318851393@nixpkgs.nixlore.dev>
In-Reply-To: <164064@nixpkgs.nixlore.dev>
References: <164064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/164064#issuecomment-1318851393
X-GitHub-Login: pshirshov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The solution is to build OVMF without CSM:

```
      qemu.ovmf.packages = [
        (pkgs.OVMF.override {
          secureBoot = true;
          csmSupport = false;
          httpSupport = true;
          tpmSupport = true;
        }).fd
      ];
```

Probably csmSupport should be set to `false` by default and, preferably, should be an option.

I'm not going to submit any patches because the contributor experience is really disappointing.
