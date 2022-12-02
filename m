From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/installer/cd-dvd: use filtered nixpkgs source
Date: Fri, 02 Dec 2022 21:38:49 +0000
Message-ID: <204178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204178
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was quite surprised when building the minimal ISO image resulted in a 3.8 GiB image (instead of ~800 MiB). This was because the `nixpkgs` registry entry pinned in `channel.nix` copies the entire `pkgs.path` directory, including `.git`.

Let's use the already available clean nixpkgs source instead.

This is still not great reproducibility-wise since *untracked* files will still be included. The next step would be to build the ISO using the flake, but it is not exposed in `flake.nix` currently. I'll look into this in a later PR.

Tested on a VPS.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/204178
base-commit: c0f50d7c5afe2123527b3d21d3cd6cd8f34d2a00
