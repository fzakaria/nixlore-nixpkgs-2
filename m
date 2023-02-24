From: "kelszo" <kelszo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging Request: Vuescan
Date: Fri, 24 Feb 2023 10:31:47 +0000
Message-ID: <217996.c1443442620@nixpkgs.nixlore.dev>
In-Reply-To: <217996@nixpkgs.nixlore.dev>
References: <217996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217996#issuecomment-1443442620
X-GitHub-Login: kelszo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cannot be packaged due to Hamrick forbidding it. See https://github.com/NixOS/nixpkgs/pull/104035 

Though, you should be able to use [vuescan.nix](https://github.com/evax/nixpkgs/blob/a3dca373557f838d7a017e276ec57ec466029270/pkgs/applications/graphics/vuescan/default.nix) and update some URLs/hashes.

Update the installPhase to include:
```nixos
installPhase = ''
    install -m755 -D VueScan/vuescan $out/bin/vuescan

    mkdir -p $out/share/icons/hicolor/scalable/apps/
    cp VueScan/vuescan.svg $out/share/icons/hicolor/scalable/apps/vuescan.svg 

    mkdir -p $out/lib/udev/rules.d/
    cp VueScan/vuescan.rul $out/lib/udev/rules.d/60-vuescan.rules

    mkdir -p $out/share/applications/
    ln -s ${desktopItem}/share/applications/* $out/share/applications
'';
```

And then install it by:
```nixos
    services.udev.packages = [ vuescan ];
    environment.systemPackages = [ vuescan ];
```
