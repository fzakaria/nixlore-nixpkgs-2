From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libfprint-2-tod1-vfs0090 won't build
Date: Tue, 07 Sep 2021 20:24:39 +0000
Message-ID: <133912.c914607066@nixpkgs.nixlore.dev>
In-Reply-To: <133912@nixpkgs.nixlore.dev>
References: <133912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/133912#issuecomment-914607066
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

until it is fixed you should be able to use this
```nix
nixpkgs.overlays = let
  pkgsPinned = import (pkgs.fetchFromGitHub {
    owner = "nixpkgs";
    repo = "nixpkgs";
    rev = "bc3039dffce5b064958a10619a95ebca36d707e1";
    sha256 = "0000000000000000000000000000000000000000000000000000";
  });
in [
      (self: super: {
        pinned = import pkgsPinned { overlays = []; };
        libfprint = self.pinned.libfprint;
        fprint = self.pinned.fprint;
      })
];
```
