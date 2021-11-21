From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cernlib: fix for gfortran10
Date: Sun, 21 Nov 2021 22:31:40 +0000
Message-ID: <146924.c974909480@nixpkgs.nixlore.dev>
In-Reply-To: <146924@nixpkgs.nixlore.dev>
References: <146924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146924#issuecomment-974909480
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This now works:
```
# nix-build -E 'with (import ./. {}); cernlib.override { stdenv = gcc11Stdenv; gfortran = gfortran11; }'
/nix/store/id22iqi2v7n4kvf4pq0gsp0vdd6jdxq3-cernlib-2006

# nix-build -E 'with (import ./. {}); cernlib.override { stdenv = gcc10Stdenv; gfortran = gfortran10; }'
/nix/store/p208cgwdp19757nhvzcv92lpxr65l83b-cernlib-2006
```
