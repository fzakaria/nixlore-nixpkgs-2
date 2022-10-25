From: "archer-65" <archer-65@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pythonPackages.dbus-next fails to build
Date: Tue, 25 Oct 2022 14:15:56 +0000
Message-ID: <197408.c1290630012@nixpkgs.nixlore.dev>
In-Reply-To: <197408@nixpkgs.nixlore.dev>
References: <197408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197408#issuecomment-1290630012
X-GitHub-Login: archer-65
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a workaround, something like this should work:
```nix
dbus = super.dbus.overrideAttrs (old: rec {
  version = "1.14.0";

  src = pkgs.fetchurl {
    url = "https://dbus.freedesktop.org/releases/dbus/dbus-${version}.tar.xz";
    sha256 = "sha256-zNfM43WW4KGVWP1mSNEnKrQ/AR2AyGNa6o/QutWK69Q=";
  };
});
```
