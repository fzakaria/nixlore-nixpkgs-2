From: "CRTified" <CRTified@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgs.adguardhome has wrong platform attribute
Date: Sun, 21 Feb 2021 16:12:36 +0000
Message-ID: <113900.c782882223@nixpkgs.nixlore.dev>
In-Reply-To: <113900@nixpkgs.nixlore.dev>
References: <113900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113900#issuecomment-782882223
X-GitHub-Login: CRTified
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hotfix for aarch64 by using `nixpkgs.overlays`:
```nix

  nixpkgs.overlays = [
    ( self: super: {
      adguardhome = super.adguardhome.overrideAttrs ( old: {
        src = pkgs.fetchurl {
          url = "https://github.com/AdguardTeam/AdGuardHome/releases/download/v${old.version}/AdGuardHome_linux_arm64.tar.gz";
          sha256 = "0yy7xl0f1zdjfb426sbbsgmmaw4jjx78lj3zg3ym4c7vk8dc4jqz";
        };
      });
    })
  ];
```
