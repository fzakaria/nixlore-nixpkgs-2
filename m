From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.pymatgen: 2020.12.3 -> 2020.12.18
Date: Wed, 23 Dec 2020 04:26:15 +0000
Message-ID: <107364.c749924087@nixpkgs.nixlore.dev>
In-Reply-To: <107364@nixpkgs.nixlore.dev>
References: <107364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107364#issuecomment-749924087
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I rebuilt this pr locally on NixOS with nixpkgs-review. Looking at this with a bit of experience (I have used this package before, although not in nix):
1. `python3{7,8}Packages.pymatgen-lammps` is broken by this update. The breakage is real. My impression, however, is that `pymatgen-lammps` is basically superseded. It hasn't been updated upstream in 2 years and the upstream README recommends using a different package.
2. `python3{7,8}Packages.dftfit` is broken because of a dependence on `pymatgen-lammps`.
3. Both of those packages are mainted by @costrouc, so pinging him.

Not that these things are done by a vote, but if they were I'd vote to merge this and mark `pymatgen-lammps` as broken.
