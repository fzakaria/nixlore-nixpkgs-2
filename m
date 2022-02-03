From: "alcarithemad" <alcarithemad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mono fails to build on aarch64-darwin
Date: Thu, 03 Feb 2022 09:51:15 +0000
Message-ID: <151720.c1028798864@nixpkgs.nixlore.dev>
In-Reply-To: <151720@nixpkgs.nixlore.dev>
References: <151720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151720#issuecomment-1028798864
X-GitHub-Login: alcarithemad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out upstream fixed this in 6.12.0.129 (nearly a year ago), but hasn't made a stable release since .122.

The current preview channel release (6.12.0.168) builds just fine (and runs at least the simple program I wanted mono for).

Nixpkgs could use the preview channel on darwin (though note that the URL below does not match the pattern in `mono/generic.nix`).
```nix
{ pkgs ? import <nixpkgs> {
    overlays = [
      (self: super: {
        mono6 = super.mono6.overrideAttrs (old: {
          version = "6.12.0.168";
          src = super.fetchurl {
            sha256 = "sha256:1b0hhd6a0l0b62x601ics8m2fnvwknnkj8nn96v3gxymng5r3y65";
            url = "https://download.mono-project.com/sources/mono/preview/mono-6.12.0.168.tar.xz";
          };
        });
      })
    ];
  }
}:
pkgs.mkShell {
  buildInputs = [
    pkgs.mono6
  ];
}
```
