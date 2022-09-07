From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix pkgs static libuv compilation error
Date: Wed, 07 Sep 2022 16:01:07 +0000
Message-ID: <189650.c1239588225@nixpkgs.nixlore.dev>
In-Reply-To: <189650@nixpkgs.nixlore.dev>
References: <189650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189650#issuecomment-1239588225
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

merge to master won't be enough. we need to wait for release of version and update version to get patched version from upstream. Or we can switch to commit from master but it's likely not a good idea for lib so many things depend on.

filure for me is on:

```
git rev-parse HEAD
3d109a257196985b20a049dafa6d9de9634a88e8

$ nix-shell -p nix-info --run "nix-info -m" 
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.62, NixOS, 22.11 (Raccoon), 22.11pre405560.2da64a81275`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(marek): `""`
 - channels(root): `"nixos, nixos-hardware"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```
