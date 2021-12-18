From: "zeta-00" <zeta-00@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: What is the correct way to disable directory indexing declaratively, using the nixos options in services.wordpress or services.httpd?
Date: Sat, 18 Dec 2021 06:14:30 +0000
Message-ID: <151159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151159
X-GitHub-Login: zeta-00
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Hello there,
I recently installed a wordpress theme named nebula on my wordpress site, using the the nixos options in services.wordpress. Anyways, when I tried to activate the nebula plugin it threw a bunch of errors, which I fixed with the extraConfig option:

define('FS_METHOD', 'direct');

but, I keep on getting another error message:

[Nebula] Directory indexing not disabled (at the time last checked). Visitors may be able to see file listings of directories such as the Includes URL or Content URL (and/or others)! Run an audit to re-scan »

In order to try and fix this I tried some wordpress plugins that automatically disable directory indexing, but they can't find the .htaccess file in the /nix/store/ ?

Any tips on how to fix this issue declaratively using the nixos options?

Note, when other plugins are activate this directory indexing error is not thrown, so I'm not even sure if this is a security issue or not?

https://github.com/chrisblakley/Nebula
https://github.com/chrisblakley/Nebula/issues/2092

### Steps to reproduce

Activate the Nebula plugin.


## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

 - system: `"aarch64-linux"`
 - host os: `Linux 5.10.52, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4`
 - channels(root): `"nixos-21.11.334247.573095944e7"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/151159
