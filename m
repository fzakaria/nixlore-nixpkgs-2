From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6: 6.3.0 -> 6.3.1
Date: Thu, 07 Jul 2022 22:15:28 +0000
Message-ID: <178171.c1178288754@nixpkgs.nixlore.dev>
In-Reply-To: <178171@nixpkgs.nixlore.dev>
References: <178171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178171#issuecomment-1178288754
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
% ulimit -n
1024
% nix-build -E 'with import <nixpkgs> {}; stdenv.mkDerivation { name = "x"; unpackPhase = "ulimit -n; exit 1"; }'

this derivation will be built:
  /nix/store/69i3v72clnj460bpw8csw87cgy4k68nr-x.drv
building '/nix/store/69i3v72clnj460bpw8csw87cgy4k68nr-x.drv'...
unpacking sources
1048576
```
But from the log on my machine.
```
-- Checking 'ulimit -n'
 -- Open files limit 1048576
```
The hydra log does have "Open files limit 1024" though.
