From: "cschmatzler" <cschmatzler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: VSCode Segmentation fault after update
Date: Tue, 08 Sep 2020 12:37:38 +0000
Message-ID: <97443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97443
X-GitHub-Login: cschmatzler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
After running `nix-rebuild switch --upgrade`, Visual Studio Code (unstable) doesn't run anymore.
`/nix/store/q5clzxjmv0bkdvpvb93q3s45znf65wp5-vscode-1.48.0/bin/.code-wrapped: line 54: 32134 Segmentation fault      (core dumped) ELECTRON_RUN_AS_NODE=1 "$ELECTRON" "$CLI" "$@"`

The same error occurs when swapping the unstable package to the stable 1.45.0 one.


### Steps to reproduce
1. Run previous build of NixOS.
2. Upgrade packages
3. VSCode does not start up anymore with above mentioned error.


## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
 - system: `"x86_64-linux"`
 - host os: `Linux 5.7.19, NixOS, 20.03.2910.42674051d12 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels(root): `"nixos-20.03.2910.42674051d12, home-manager-20.03, nixos-unstable-20.09pre239318.c59ea8b8a0e"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/97443
