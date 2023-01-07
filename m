From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glaxnimate
Date: Sat, 07 Jan 2023 23:00:17 +0000
Message-ID: <208707.c1374644884@nixpkgs.nixlore.dev>
In-Reply-To: <208707@nixpkgs.nixlore.dev>
References: <208707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208707#issuecomment-1374644884
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just can up with this
```
{ lib
, stdenv
, fetchFromGitLab
, cmake
, zlib
, potrace
, ffmpeg
, libarchive
, python3
, full
, wrapQtAppsHook
  # Python3
}:

stdenv.mkDerivation rec {
  pname = "glaxnimate";
  version = "0.5.1";

  src = fetchFromGitLab {
    owner = "mattbas";
    repo = "${pname}";
    rev = "${version}";
    sha256 = "G4ykcOvXXnVIQZUYpRIrALtDSsGqxMvDtcmobjjtlKw=";
    fetchSubmodules = true;
  };

  nativeBuildInputs = [
    cmake
    wrapQtAppsHook
  ];
  
  buildInputs = [
    zlib
    potrace
    ffmpeg
    # gst_all_1.gst-libav # Note that since gst-libav-1.6, libav is actually ffmpeg
    libarchive
    python3
    full    
  ];

  meta = with lib; {
    homepage = "https://gitlab.com/mattbas/glaxnimate";
    description = "Simple vector animation program.";
    license = licenses.gpl3;
    maintainers = with maintainers; [ tobiasBora ];
    platforms = platforms.linux;
  };
}

```
it works but when I integrate it in nixpkgs I get an error about 
```
Package ‘qtwebkit-5.212.0-alpha4’ in /home/leo/nixpkgs/pkgs/development/libraries/qt-5/qtModule.nix:72 is marked as insecure, refusing to evaluate.
```
so I need to investigate
