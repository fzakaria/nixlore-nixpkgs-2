From: "antifuchs" <antifuchs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: yubioath-desktop: No module 'ykman.descriptor'
Date: Thu, 15 Apr 2021 17:56:17 +0000
Message-ID: <119552.c820621381@nixpkgs.nixlore.dev>
In-Reply-To: <119552@nixpkgs.nixlore.dev>
References: <119552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119552#issuecomment-820621381
X-GitHub-Login: antifuchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you! I could work around the issue by using:

``` nix
    (yubioath-desktop.overrideAttrs (old: rec {
      version = "5.0.5";
      src = pkgs.fetchurl {
        url = "https://github.com/Yubico/yubioath-desktop/archive/refs/tags/yubioath-desktop-${version}.tar.gz";
        sha256 = "sha256-Eu0igmXhhgPFac8TZq8Lzx9uopoxT2SWS4/ijEywOYY=";
      };
      patches = [ ];
    }))
```

for now (this may break some of the things fixed in patches)
