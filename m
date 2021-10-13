From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] plasma5Packages.sonnet: make the build deterministic
Date: Wed, 13 Oct 2021 07:11:41 +0000
Message-ID: <141463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141463
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

plasma5Packages.sonnet is a non-deterministic package:

    $ nix build -f . plasma5Packages.sonnet --rebuild --keep-failed
    $ diffoscope ... ....check
    --- .../lib/libKF5SonnetCore.so.5.85.0
    +++ ....check/lib/libKF5SonnetCore.so.5.85.0
    - readelf --wide --decompress --hex-dump=.rodata {}
    <binary data changes>

It happens because `.rodata` contains a serialized QHash form of
on-disk trigram data. By default QHash is non-deterministic and
order of trigram entries varies from build to build. Let's
stabilize the output by making QHash deterministic just for build
time of sonnet.

Tested as:

    $ nix build -f . plasma5Packages.sonnet --repeat 1

---
GitHub: https://github.com/NixOS/nixpkgs/pull/141463
base-commit: fbaf0c0f52d0075e4a9569002d017be908a43e64
