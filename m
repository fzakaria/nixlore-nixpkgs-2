From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [NixOS 21.11] nixos/mattermost: fix evaluation with Nix >= 2.6
Date: Sat, 12 Mar 2022 13:06:01 +0000
Message-ID: <163834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163834
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following evaluation fails on NixOS 21.11 with Nix versions >= 2.6 and is fixed by this PR:
```bash
read -d '' nixosSystem <<'EOF' || :
(import /path/to/nixpkgs/nixos {
  configuration = { pkgs, lib, ... }: {
    services.mattermost = {
      enable = true;
      siteUrl = "";
    };
    boot.loader.systemd-boot.enable = true;
    fileSystems."/".device = "_";
  };
}).system.outPath
EOF
nix shell nixpkgs/38346f64616c3176f73ad0f20e51557ec0f3d75d#nix_2_6 -c nix eval --impure --expr "$nixosSystem"
```
See also: https://github.com/NixOS/nix/issues/6156

---
GitHub: https://github.com/NixOS/nixpkgs/pull/163834
base-commit: e3c697f701a0a27086da0fe0818859310644ce5a
