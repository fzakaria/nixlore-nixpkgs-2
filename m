From: "pmarreck" <pmarreck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `extra-utils` is not allowed to refer to the following paths `util-linux-2.39-mount`
Date: Tue, 18 Jul 2023 16:49:02 +0000
Message-ID: <243820.c1640579944@nixpkgs.nixlore.dev>
In-Reply-To: <243820@nixpkgs.nixlore.dev>
References: <243820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243820#issuecomment-1640579944
X-GitHub-Login: pmarreck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ran into the same exact issue over here. Also running on ZFS root. (The discourse link above is mine.)

```
bash> nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.3.12, NixOS, 23.11 (Tapir), 23.11pre503950.e74e68449c3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.1`
 - channels(pmarreck): `""`
 - channels(root): `"nixos, nixos-hardware, nixos-master, nixos-stable-22.11, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
 ```
 
EDIT: Fixed by updating to master. I think I'll be converting to flakes soon, thanks to this
