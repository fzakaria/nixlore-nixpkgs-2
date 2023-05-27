From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: btrfs-assistant
Date: Sat, 27 May 2023 21:18:51 +0000
Message-ID: <232444.c1565686864@nixpkgs.nixlore.dev>
In-Reply-To: <232444@nixpkgs.nixlore.dev>
References: <232444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232444#issuecomment-1565686864
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
{ lib
, stdenv
, fetchFromGitLab
, cmake
, wrapQtAppsHook
, qt5
, btrfs-progs
, polkit
}:

stdenv.mkDerivation rec {
  pname = "btrfs-assistant";
  version = "1.8";

  src = fetchFromGitLab {
    owner = pname;
    repo = pname;
    rev = version;
    hash = "sha256-Ay2wxDVue+tG09RgAo4Zg2ktlq6dk7GdIwAlbuVULB4=";
  };

  nativeBuildInputs = [ cmake wrapQtAppsHook ];

  buildInputs = [
    qt5.qttools
    qt5.qtwayland
    btrfs-progs
  ];

  cmakeFlags = [ "-DCMAKE_BUILD_TYPE='Release'" ];

  preFixup = ''
    substituteInPlace $out/bin/btrfs-assistant \
      --replace "btrfs-assistant-bin" "$out/bin/btrfs-assistant-bin"
    substituteInPlace $out/bin/btrfs-assistant-launcher \
      --replace "btrfs-assistant" "$out/bin/btrfs-assistant" \
      --replace '--xdg-runtime="''${XDG_RUNTIME_DIR}"' "--xdg-runtime=/run/user/0" \
      --replace '--platform="''${QT_QPA_PLATFORM}"' "--platform=wayland"
  '';
}
```
Haven't seen such poorly written program for ages. It would rather stick to its dirty hack to get root permission before itself runs, rather than obtaining root privileges when the corresponding operation requires. SO:

1. If you set your `XDG_RUNTIME_DIR` to `/run/user/<your uid>`, it complaints that the directory is not owned by root.
2. If you set it to `/run/user/0`, it won't find any wayland protocol to start with.

If anyone still wants to use this please figure out the issues and submit it yourself.
