From: "Creator54" <Creator54@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cerebro launcher
Date: Fri, 10 Feb 2023 17:41:18 +0000
Message-ID: <214977.c1426133723@nixpkgs.nixlore.dev>
In-Reply-To: <214977@nixpkgs.nixlore.dev>
References: <214977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214977#issuecomment-1426133723
X-GitHub-Login: Creator54
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Until packaged, you can checkout the appImage
## cerebro.nix
```bash
let
  version = "0.11.0";
in { pkgs ? import <nixpkgs> {} }:
pkgs.appimageTools.wrapType2 {
  name = "Cerebro";
  src = pkgs.fetchurl {
    url = "https://github.com/cerebroapp/cerebro/releases/download/v${version}/Cerebro-${version}.AppImage";
    sha256 = "sha256-+rjAMoQI3KTmHGFnyFoe20qIrAEi0DL3ksInFy677P8=";
  };
}
```
nix-env -i -f cerebro.nix
