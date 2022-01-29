From: "unclechu" <unclechu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_nixos-21.11:_perlPackages.ImageMagick_fails_to_build_(Shutt?= =?utf-8?q?er=E2=80=99s_dependency)?=
Date: Sat, 29 Jan 2022 10:21:42 +0000
Message-ID: <156826.c1024883540@nixpkgs.nixlore.dev>
In-Reply-To: <156826@nixpkgs.nixlore.dev>
References: <156826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156826#issuecomment-1024883540
X-GitHub-Login: unclechu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While it’s not yet in the nixos-21.11 channel I have this as a temporary fix (an overlay):
``` nix
self: super:
let
  imagemagick = super.imagemagick.overrideAttrs (_: {
    # Picked from https://github.com/NixOS/nixpkgs/pull/156920
    # It’s already merged to “release-21.11”, so it should be soon available in one of the next
    # releases of “nixos-21.11” channel. TODO: Remove this overlay when it’s not needed anymore.
    patches = [
      # fix a type confusion bug introduced in 7.1.0-20 with commit 075565e93c71bcaaabf0ce70b7d1060bccdf0020
      (super.fetchpatch {
        url = "https://github.com/ImageMagick/ImageMagick/commit/62845d5672eca4446b952dd0ab2e3e0dab0309d4.patch";
        sha256 = "1kni5i8b5hl69niypidm90mhir8cafi6r9i857fxdlv045h3dg4p";
      })
    ];
  });

  perlPackages = super.perlPackages.override {
    pkgs = super // { inherit imagemagick; };
  };
in
{
  shutter = super.shutter.override {
    inherit imagemagick perlPackages;
  };
}
```
