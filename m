From: "anttisoikkeli" <anttisoikkeli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Monero 0.17.1.9 -> 0.17.2.1
Date: Fri, 30 Apr 2021 07:35:31 +0000
Message-ID: <121120.c829904442@nixpkgs.nixlore.dev>
In-Reply-To: <121120@nixpkgs.nixlore.dev>
References: <121120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121120#issuecomment-829904442
X-GitHub-Login: anttisoikkeli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An idea: monero-gui-bin? I at least would be fine with just something like:
```nix
let
  pkgs = import <nixpkgs> {};
in
pkgs.stdenv.mkDerivation rec {
  pname = "monero-gui-bin";
  version = "0.17.2.1";

  src = pkgs.fetchurl {
    url = "https://downloads.getmonero.org/gui/monero-gui-linux-x64-v0.17.2.1.tar.bz2";
    # Check out latest name and hash from https://github.com/monero-project/monero-gui/releases
    sha256 = "72dfca40797201604a6b2fb97935037f62d3153360695cf732dee3d12e167da3";
  };

  installPhase = ''
    mkdir -p $out/bin
    mv monero-wallet-gui $out/bin
    mv monerod $out/bin
  '';
}
```
