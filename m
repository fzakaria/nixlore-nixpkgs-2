From: "moonpiedumplings" <moonpiedumplings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: quarto does not work with vscode visual editor mode
Date: Sat, 16 Dec 2023 08:56:37 +0000
Message-ID: <256074.c1858766051@nixpkgs.nixlore.dev>
In-Reply-To: <256074@nixpkgs.nixlore.dev>
References: <256074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256074#issuecomment-1858766051
X-GitHub-Login: moonpiedumplings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can replicate on CachyOS (arch based), using Code-OSS, a FOSS build of vscode.

Here's the shell.nix I'm using: <https://github.com/moonpiedumplings/moonpiedumplings.github.io/blob/d0e8cd199f34c038c1a0d855ee78695016afc239/shell.nix>
```
[moonpie@cachyos-x8664 moonpiedumplings.github.io]$ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/zzjrl1zzc0lbwlc8dvs98l5k906cwd7z-nix-info
copying path '/nix/store/zzjrl1zzc0lbwlc8dvs98l5k906cwd7z-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.5-zen1-1-zen, CachyOS Linux, noversion, rolling`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```
Get the same error, but with a different nix store path:

![image](https://github.com/NixOS/nixpkgs/assets/43561042/5b262e90-d240-4ca6-b38f-5af562ea5ca2)

`Request pandoc_list_extensions failed with message: spawn /nix/store/s3b5na781viya0043d0r2hpk8fkxx6qp-quarto-1.3.450/bin/tools/pandoc ENOENT`
