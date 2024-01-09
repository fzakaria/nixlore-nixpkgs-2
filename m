From: "Mastermindaxe" <Mastermindaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onagre: fix add dependencies and wrap binary
Date: Tue, 09 Jan 2024 17:09:55 +0000
Message-ID: <235072.c1883453651@nixpkgs.nixlore.dev>
In-Reply-To: <235072@nixpkgs.nixlore.dev>
References: <235072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235072#issuecomment-1883453651
X-GitHub-Login: Mastermindaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## System info:
```sh
❯ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/zzjrl1zzc0lbwlc8dvs98l5k906cwd7z-nix-info
copying path '/nix/store/zzjrl1zzc0lbwlc8dvs98l5k906cwd7z-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.64, NixOS, 23.11 (Tapir), 23.11.20231129.057f9ae`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(florian): `"nixos-23.11, nixpkgs"`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/home/florian/.nix-defexpr/channels/nixpkgs`
```
This is running Gnome and Wayland

---

## Nixpkgs review
The build from `nixpkgs-review pr 235072` runs for me. See image.
![image](https://github.com/NixOS/nixpkgs/assets/33257997/dafe6aff-5cda-49af-9ead-70255266671d)
I use fractional scaling so that's another problem :sweat_smile: But the application launches although it gives me the same log messages as the other user above
```sh
[nix-shell:~/.cache/nixpkgs-review/pr-235072]$ onagre 
Failed to parse theme:
Failed to open config file
Failing back to default theme
```
I do not get the panic at the end.

---

## `a-kenji`s provided nix flake
The other command that is mentioned here fails for me under NixOS with Gnome:
```sh
❯ nix run github:a-kenji/dotfiles/update/onagre#nixosModules.home.onagre
Failed to parse theme:
Failed to open config file
Failing back to default theme
thread 'main' panicked at 'called `Option::unwrap()` on a `None` value', /nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-vendor-cargo-deps/c19b7c6f923b580ac259164a89f2577984ad5ab09ee9d583b888f934adbbe8d0/wgpu-hal-0.15.4/src/gles/egl.rs:733:65
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
```

---

I'd be glad to provide further information if needed! Thanks for the work so far guys!
