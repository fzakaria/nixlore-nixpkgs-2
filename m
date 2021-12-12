From: "maydayv7" <maydayv7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Package the (Pop!_OS) COSMIC Desktop Environment
Date: Sun, 12 Dec 2021 06:39:17 +0000
Message-ID: <144411.c991843560@nixpkgs.nixlore.dev>
In-Reply-To: <144411@nixpkgs.nixlore.dev>
References: <144411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144411#issuecomment-991843560
X-GitHub-Login: maydayv7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you please also include `pop-shell-shortcuts` if possible
I have packaged it as follows: (basically the same as the `pop-launcher`, works properly on GNOME 41)
```nix
{ lib, stdenv, fetchFromGitHub, rustPlatform, pkg-config, gtk3 }:
stdenv.mkDerivation rec
{
  pname = "pop-shell-shortcuts";
  version = "master-29";

  src = fetchFromGitHub
  {
    owner = "pop-os";
    repo = "shell-shortcuts";
    rev = "005f76c8e59d924a7edb59a2d08030d439b7fd45";
    sha256 = "sha256-/o6sQ/EieIbZrD7p1dwYOQ+uBsk+zf3vjnPXOcD890Q=";
  };

  cargoDeps = rustPlatform.fetchCargoTarball
  {
    inherit src;
    name = "${pname}-${version}";
    hash = "sha256-E8SsQcUdSS3hTD4/hzCnWpD9VrrMaNFzA5LRG4vbaGg=";
  };

  nativeBuildInputs = [ pkg-config rustPlatform.cargoSetupHook rustPlatform.rust.cargo ];
  buildInputs = [ gtk3 ];

  installFlags = [ "prefix=$(out)" "DESTDIR=" ];

  meta = with lib;
  {
    description = "Application for displaying and demoing Pop Shell shortcuts";
    license = licenses.gpl3Only;
    homepage = "https://github.com/pop-os/shell-shortcuts";
    platforms = platforms.linux;
    maintainers = with maintainers; [ <name> ];
  };
}
```
