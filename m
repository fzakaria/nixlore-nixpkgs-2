From: "ADKaster" <ADKaster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ladybird: unstable-2023-01-17 -> unstable-2024-03-16
Date: Mon, 18 Mar 2024 00:33:36 +0000
Message-ID: <248456.c2002684671@nixpkgs.nixlore.dev>
In-Reply-To: <248456@nixpkgs.nixlore.dev>
References: <248456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248456#issuecomment-2002684671
X-GitHub-Login: ADKaster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fgaz  I've updated the ladybird PR here to the latest current rev and tested it on both macOS Sonoma (apple silicon) and Ubuntu 22.04 (x86_64).

There were a few extra upstream changes since the last time I looked at this package:

- The app name was changed to `Ladybird` with a capital L
- The macOS app bundle should be fully self-contained now
- Most internal helper process executables were moved to $PREFIX/libexec. The way that Ladybird/CMakeLists.txt reads CMAKE_INSTALL_LIBEXECDIR to embed in the binary really really wants the path to be relative to $CMAKE_INSTALL_PREFIX rather than an absolute path. I'm assuming that nixpkgs would rather we patch the CMakeLists.txt than pass a relative path with -DCMAKE_INSTALL_LIBEXECDIR=libexec?
- A few more downloaded files were added, including another Unicode file (IDNAMappingTable.txt), the public suffix list (upstream cmake just downloads `master`, but I pinned it), and a standard ICC profile from Adobe.
- The macOS port by default uses a custom AppKit/Cocoa UI instead of Qt. More patches are needed to properly support both UI toolkits in the nix file.
- OpenGL is used for graphics-accelerated painting, and WebGL features. I could not get this to work properly on GNU/Linux (Ubuntu), so I disabled the feature on Linux.
- There's CMake feature detection on non-macOS to use pulse audio if available. If pulse audio is not available, it falls back to Qt multimedia.
