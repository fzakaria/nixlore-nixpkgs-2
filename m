From: "ymatsiuk" <ymatsiuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xdg-desktop-portal-wlr needs to call a program to choose screencast output
Date: Tue, 04 May 2021 16:13:04 +0000
Message-ID: <121678.c832064705@nixpkgs.nixlore.dev>
In-Reply-To: <121678@nixpkgs.nixlore.dev>
References: <121678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121678#issuecomment-832064705
X-GitHub-Login: ymatsiuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

meanwhile this is the quick override you can use to mitigate the issue:

```nix
{pkgs, lib, ... }:
{
  nixpkgs.overlays = [
    (self: super: {
      xdg-desktop-portal-wlr = super.xdg-desktop-portal-wlr.overrideAttrs
        (oldAttrs: rec {
          nativeBuildInputs = oldAttrs.nativeBuildInputs ++ [ pkgs.makeWrapper ];
          postInstall = ''
            wrapProgram $out/libexec/xdg-desktop-portal-wlr --prefix PATH ":" ${lib.makeBinPath [ pkgs.slurp ]}
          '';
        });
    })
  ];
}
```
