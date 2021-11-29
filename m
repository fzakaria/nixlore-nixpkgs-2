From: "merspieler" <merspieler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package: lifeograph
Date: Mon, 29 Nov 2021 22:00:35 +0000
Message-ID: <147943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147943
X-GitHub-Login: merspieler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Based on recommendation in the matrix room I post my currently working nix file for lifeograph here

```
{ fetchgit
, pkgconfig
, stdenv
, meson
, ninja
, lib
, libgcrypt
, enchant
, gtkmm3
, libchamplain
}:

stdenv.mkDerivation rec {
  pname = "lifeograph";
  version = "2.0.2";

  src = fetchgit {
    url = https://git.launchpad.net/lifeograph;
    rev = "d635bbb30011c0d33c33643e6fa5c006f98ed7d6";
    sha256 = "0j9wn5bj7cbfnmyyx7ikx961sksv50agnb53prymldbsq43rfgnq";
  };

  nativeBuildInputs = [
    meson
    ninja
    pkgconfig
  ];
  buildInputs = [
    libgcrypt
    enchant
    gtkmm3
    libchamplain
  ];

  meta = with lib; {
    homepage = http://lifeograph.sourceforge.net/wiki/Main_Page;
    description = "Lifeograph is an off-line and private journal and note taking application";
    license = licenses.gpl3Only;
    maintainers = with maintainers; [];
  };
}
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/147943
