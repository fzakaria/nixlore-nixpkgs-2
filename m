From: "amazari" <amazari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixpkgs-unstable: update as of today (14 Apr 22) fails due to missing lib.utils
Date: Thu, 14 Apr 2022 01:08:30 +0000
Message-ID: <168569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168569
X-GitHub-Login: amazari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

update as of today (14 Apr 22) fails due to missing lib.utils
`
error: attribute 'utils' missing

       at /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/services/x11/desktop-managers/gnome.nix:458:9:
          457|         with pkgs.gnome;
          458|         lib.utils.removePackagesByName
             |         ^
          459|           ([
`

I suspect that the big Gnome 42 merge depends on a newly introduced util function in the namespace lib.utils. For some reason lib, on my current system, do not expose an 'utils' attributes set.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/168569
