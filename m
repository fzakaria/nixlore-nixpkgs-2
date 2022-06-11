From: "luizribeiro" <luizribeiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] *: riscv fixes/changes
Date: Sat, 11 Jun 2022 20:05:53 +0000
Message-ID: <168826.c1152990386@nixpkgs.nixlore.dev>
In-Reply-To: <168826@nixpkgs.nixlore.dev>
References: <168826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168826#issuecomment-1152990386
X-GitHub-Login: luizribeiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Madouura, I had similar problems with HDMI on Fedora - which is why I haven't been using it. I'll give it a try later.

FWIW I was able to get Wifi working by applying an overlay which copies `brcmfmac43430-sdio.AP6212.txt` as `brcmfmac43430-sdio.starfive,visionfive-v1.txt`:

```nix
nixpkgs.overlays = [
  (pkgs: prev: {
    linux-firmware = prev.linux-firmware.overrideAttrs (old: {
      postInstall = ''
        cp $out/lib/firmware/brcm/brcmfmac43430-sdio.AP6212.txt \
          $out/lib/firmware/brcm/brcmfmac43430-sdio.starfive,visionfive-v1.txt
      '';
      outputHash = null;
    });
  })
];
```

There is an [upcoming upstream patch](https://lore.kernel.org/all/CADWks+YJm8bi+KPXYTvQ3JrriDW2dcdxfSZ2O5J0vfhfC654Tw@mail.gmail.com/) to `linux-firmware` for this though - so not sure if it is worth it getting a package for this firmware into `nixpkgs` (or patching `linux-firmware` ourselves).
