From: "raspher" <raspher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Kommit
Date: Mon, 12 Feb 2024 23:07:31 +0000
Message-ID: <217631.c1939757904@nixpkgs.nixlore.dev>
In-Reply-To: <217631@nixpkgs.nixlore.dev>
References: <217631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217631#issuecomment-1939757904
X-GitHub-Login: raspher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've worked on it a little, got something... Definitely not perfect as there are a lot of segfaults when opening a repo, seems not even usable atm. I've found that they should know about their segfaults as compiler warns them even in their [build job](https://invent.kde.org/sdk/kommit/-/jobs/1441058). Maybe it's just qt5 related, idk.

Current work for future packagers, do what you want with it (and test it before sending PR):
```nix
{ cmake
, extra-cmake-modules
, fetchFromGitLab
, lib
, libgit2
, libsForQt5
, nix-update-script
, openssl
, pcre
, pkg-config
, stdenv
, zlib
}:

stdenv.mkDerivation rec {
  pname = "kommit";
  version = "1.3.1";

  src = fetchFromGitLab {
    domain = "invent.kde.org";
    owner = "sdk";
    repo = "kommit";
    rev = "v${version}";
    hash = "sha256-H/GPgS63fNI1t6gIavTpoBX+yCkCa1sU50eKluHv5Ao=";
  };

  nativeBuildInputs = with libsForQt5; [
    cmake
    kdoctools
    pkg-config
    qt5.wrapQtAppsHook
  ];

  buildInputs = with libsForQt5; [
    dolphin.dev
    extra-cmake-modules
    kconfigwidgets
    kcoreaddons
    kcrash
    kdbusaddons
    ki18n
    kio
    ktexteditor
    ktextwidgets
    libgit2
    openssl
    pcre
    zlib
  ];

  # todo: uncomment this when `nix-update` is version higher than 1.1.0
  #passthru.updateScript = nix-update-script {
  #  extraArgs = [ "--version-regex" "^(v[0-9.]+)$" ];
  #};

  meta = with lib; {
    description = "Graphical Git Client";
    homepage = "https://invent.kde.org/sdk/kommit";
    license = licenses.gpl3Only;
    maintainers = with maintainers; [  ];
    platforms = platforms.linux; 
  };
}

```
