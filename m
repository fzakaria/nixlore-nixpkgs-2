From: "baronleonardo" <baronleonardo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [package request] Seahorse Nautilus extension
Date: Wed, 14 Dec 2022 09:02:35 +0000
Message-ID: <189671.c1350673961@nixpkgs.nixlore.dev>
In-Reply-To: <189671@nixpkgs.nixlore.dev>
References: <189671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189671#issuecomment-1350673961
X-GitHub-Login: baronleonardo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar

I have started doing this but I 2 issues
1- I can't understand how can I handle the install part (after building)
2- how can I add or link the output to nautilus derivation output

till now that what I have

```nix
{ meson, python3, gtk3, gnupg, cmake, pkg-config, gnome, libcryptui, gcr, libnotify, gpgme, ninja, mkDerivation, fetchgit }:
mkDerivation {
  name = "seahorse-nautilus";
  src = fetchgit {
    url = "https://gitlab.gnome.org/GNOME/seahorse-nautilus.git";
    sha256 = "d59dc92f4f703b734dac82ce0c186c1751133df5";
  };

  nativeBuildInputs = [
    meson
    python3
    cmake
    pkg-config
    ninja
  ];

  buildInputs = [
    gtk3.dev
    gnupg
    gnome.nautilus.dev
    libcryptui
    gcr
    libnotify
    gpgme
  ];

  meta = with lib; {
    description = "An extension for Nautilus (also known as Files) which allows encryption and decryption of OpenPGP files using GnuPG.";
    homepage = "https://gitlab.gnome.org/GNOME/seahorse-nautilus";
    license = licenses.gpl2;
    platforms = platforms.linux;
    maintainers = teams.gnome.members;
  };
}
```
