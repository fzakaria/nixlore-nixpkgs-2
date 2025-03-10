From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sane does not offer a way to add firmware-files
Date: Mon, 10 Mar 2025 20:53:25 +0000
Message-ID: <112337.c2711798972@nixpkgs.nixlore.dev>
In-Reply-To: <112337@nixpkgs.nixlore.dev>
References: <112337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112337#issuecomment-2711798972
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> A cleaner way would be to have a `hardware.sane.package` option 

This option has since been introduced: https://github.com/NixOS/nixpkgs/commit/d65c4445a9842de6759719b131227293df1b5549

But this only helps when `saned` is used. Many programs (such as simple-scan, libreoffice, Lutris/Bottles,...) use the backend directly. Unless `sane-backend` is modified to discover additional firmware at runtime (instead of searching its own nix-store-path), rebuilds might be pretty much unavoidable.

To limit the extend of rebuilds, one can use
```nix
pkgs.simple-scan.override { sane-backends = pkgs.sane-backends.override {
    # expects `1300_0C26.nal` to be relative to this file
    extraFirmware = [{
      src = ./.;
      name = "1300_0C26.nal";
      backend = "epjitsu";
    }];
  };
};
```
