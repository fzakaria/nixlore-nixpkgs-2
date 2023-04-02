From: "Corristo" <Corristo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: signal-desktop is broken on Wayland
Date: Sun, 02 Apr 2023 22:39:55 +0000
Message-ID: <222043.c1493457041@nixpkgs.nixlore.dev>
In-Reply-To: <222043@nixpkgs.nixlore.dev>
References: <222043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222043#issuecomment-1493457041
X-GitHub-Login: Corristo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've fixed this locally by using the following overlay:

```
  nixpkgs.overlays = [
    (self: super: {
      signal-desktop = super.signal-desktop.overrideAttrs (old: {
        preFixup = old.preFixup + ''
          gappsWrapperArgs+=(
            --add-flags "--enable-features=UseOzonePlatform"
            --add-flags "--ozone-platform=wayland"
          )
        '';
      });
    })
  ];
```
