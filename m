From: "djanatyn" <djanatyn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fend: 0.1.14 -> 0.1.16
Date: Sat, 29 May 2021 13:51:09 +0000
Message-ID: <124876.c850836938@nixpkgs.nixlore.dev>
In-Reply-To: <124876@nixpkgs.nixlore.dev>
References: <124876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124876#issuecomment-850836938
X-GitHub-Login: djanatyn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested again, looks fine:
```bash
#!/bin/bash

function download() {
    sudo nix-store -r /nix/store/by7hsck69yhsij416np2990if7fvm0v0-fend-0.1.16 \
        --option binary-caches 'https://cache.nixos.org/ https://nix-community.cachix.org/' \
        --option trusted-public-keys '
        nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs=
        cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
        '
}

"$(download)/bin/fend" <<EOF
1 lightyear to parsecs
6 ÷ 3
EOF
```
```bash
: > approx. 0.3066013937 parsecs
: > 2
: > 
```
