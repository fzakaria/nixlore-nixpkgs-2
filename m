From: "yeetpro420" <yeetpro420@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Pop shell (Pop!_OS's tiling windows manager extension for GNOME shell)
Date: Thu, 09 Jul 2020 13:37:32 +0000
Message-ID: <92769.c656132319@nixpkgs.nixlore.dev>
In-Reply-To: <92769@nixpkgs.nixlore.dev>
References: <92769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/92769#issuecomment-656132319
X-GitHub-Login: yeetpro420
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is what I use, anyone is free to go ahead and merge this (or fix it):
```nix
{ stdenv, fetchFromGitHub, nodejs, nodePackages, glib }:

stdenv.mkDerivation rec {
  pname = "gnome-shell-extension-popshell";
  version = "1.0.0";

  src = fetchFromGitHub {
    owner = "pop-os";
    repo = "shell";
    rev = "master_focal";
    sha256 = "1ygqzmvh6fjl1yc9rxb9mmis7ywaxqfnx6hn3clhl4y3vv5f19gn";
  };

  nativeBuildInputs = [ nodePackages.typescript glib ];

  makeFlags = [ "INSTALLBASE=$(out)/share/gnome-shell/extensions" ];
}
```
