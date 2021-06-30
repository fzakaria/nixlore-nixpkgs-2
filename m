From: "lammermann" <lammermann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vega-lite cli tools not working
Date: Wed, 30 Jun 2021 07:36:50 +0000
Message-ID: <128745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128745
X-GitHub-Login: lammermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When trying to use any of the vega-lite cli tools (vl2svg, vl2png, vl2pdf, vl2vg) it stops with the error "Cannot find module 'vega' " 

**To Reproduce**
Steps to reproduce the behavior:
1. `nix-env -iA nixos.nodePackages.vega-lite`
2. `vl2svg --help` here it stops with an error

I could reproduce this behavior with release-21.05, release-20.09 as well as with nixpkgs-unstable branches.

**Expected behavior**
It should take the json description as a command line argument and print the resulting svg on stdout (or in the example with the `--help` command line argument it should print out the usage information).

**Additional context**
The vega module that cannot be found is listed under `peerDependencies` and not under `dependencies` in the `package.json` file. Maybe that is the reason why this dependency isn't bundled with the other vega-lite dependencies.

**Notify maintainers**
@MMesch @doronbehar 

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.83, NixOS, 20.09.2238.b94726217f7 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.9`
 - channels(benjamin): `"home-manager-20.09, nixpkgs-unstable-21.05pre285620.fc98e85759e"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/128745
