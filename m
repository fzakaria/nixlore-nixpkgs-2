From: "nixinator" <nixinator@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jamesdsp: init at 2.3
Date: Wed, 02 Feb 2022 11:50:25 +0000
Message-ID: <154158.c1027861047@nixpkgs.nixlore.dev>
In-Reply-To: <154158@nixpkgs.nixlore.dev>
References: <154158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154158#issuecomment-1027861047
X-GitHub-Login: nixinator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Audio4Linux/JDSP4Linux/issues/32

qmake wants to use pkg-config to find where glibmm lives.... I've added it ,  it now finds glibmm! . I have limited time to play with this today, but it got a little bit further for you.

thanks for your efforts so far. 

```
{ lib
, mkDerivation
, fetchFromGitHub
, pipewire
, qtsvg
, glibmm
, libspatialaudio
, qmake
, git
, makeDesktopItem
, pkg-config
, libarchive
}:

mkDerivation rec{
  pname = "jamesdsp";
  version = "2.3";
  src = fetchFromGitHub rec{
    owner = "Audio4Linux";
    repo = "JDSP4Linux";
    fetchSubmodules = true;
    rev = version;
    hash = "sha256-Hkzurr+s+vvSyOMCYH9kHI+nIm6mL9yORGNzY2FXslc=";
  };

  patches = [ ./0001-Make-project-work-on-nix.patch ];
  buildInputs = [ glibmm libarchive ];
  nativeBuildInputs = [ qmake pkg-config ];

  propagatedBuildInput = [
    glibmm
    qtsvg
    pipewire
    glibmm
    libspatialaudio
    (makeDesktopItem {
      name = "jamesdsp.desktop";
      desktopName = "JamesDSP";
      genericName = "Audio effects processor";
      exec = "jamesdsp";
      icon = "jamesdsp";
      comment = "JamesDSP for Linux";
      categories = "AudioVideo;Audio";
      startupNotify = false;
      terminal = false;
      type = "Application";
      extraDesktopEntries = {
        Keywords = "equalizer;audio;effect";
      };
    })
  ];

  meta = with lib;{
    description = "An audio effect processor for PipeWire clients";
    homepage = "https://github.com/Audio4Linux/JDSP4Linux";
    license = licenses.gpl3Only;
    mantainer = with mantainers;[ pasqui23 ];
  };
}

```
