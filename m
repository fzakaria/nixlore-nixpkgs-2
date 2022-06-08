From: "unclechu" <unclechu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-22.05.538.d9794b04bff: gst-plugins-good-1.20.1 fails to build with 'moc-qt5 moc' not found
Date: Wed, 08 Jun 2022 01:35:28 +0000
Message-ID: <176482.c1149350791@nixpkgs.nixlore.dev>
In-Reply-To: <176482@nixpkgs.nixlore.dev>
References: <176482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176482#issuecomment-1149350791
X-GitHub-Login: unclechu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar Yep, that was it. A temporary fix before  https://github.com/NixOS/nixpkgs/pull/176345  is released:

``` nix
{ nheko, gst_all_1, libsForQt5 }:
let
  fixBrokenQtSupportForGstPluginsGood = drv: drv.overrideAttrs (srcAttrs: {
    buildInputs =
      let
        gst-plugins-good = gst_all_1.gst-plugins-good.overrideAttrs (srcAttrs: {
          nativeBuildInputs = srcAttrs.nativeBuildInputs ++ [ libsForQt5.qtbase ];
        });
      in
        builtins.filter (x: lib.getName x != "gst-plugins-good") srcAttrs.buildInputs
        ++ [ gst-plugins-good ];
  });
in
  fixBrokenQtSupportForGstPluginsGood nheko
```
