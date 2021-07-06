From: "cburstedde" <cburstedde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] petsc: refactor using mpi and p4est
Date: Tue, 06 Jul 2021 05:58:06 +0000
Message-ID: <128856.rc664255993@nixpkgs.nixlore.dev>
In-Reply-To: <128856.rc664057128@nixpkgs.nixlore.dev>
References: <128856@nixpkgs.nixlore.dev> <128856.rc664057128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128856#discussion_r664255993
X-GitHub-Login: cburstedde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/petsc/default.nix b/pkgs/development/libraries/science/math/petsc/default.nix
> @@ -30,23 +54,31 @@ stdenv.mkDerivation rec {
>      patchShebangs .

Tried this and it's working. I'm flying blind here, no guarantees on purity etc.

I found that `lib/petsc/bin/petscmpiexec` uses `csh`, which is not in nix currently.
There are also installed files that contain `/usr/bin/env python` on the first line:

 * result/lib/petsc/bin/configureTAS.py
 * result/lib/petsc/bin/extract.py
