From: "lionello" <lionello@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: warning: name collision in input Nix expressions, skipping '/Users/wu/.nix-defexpr/channels_root/nixpkgs'
Date: Mon, 13 Dec 2021 16:28:26 +0000
Message-ID: <136136.c992651921@nixpkgs.nixlore.dev>
In-Reply-To: <136136@nixpkgs.nixlore.dev>
References: <136136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136136#issuecomment-992651921
X-GitHub-Login: lionello
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got the same error after I had added `nixos` as a channel for the non-root user, but the error persisted after removing the channel. `nix-info` shows root has two channels:
```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 21.1.0, macOS 12.0.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.4`
 - channels(lionello): `""`
 - channels(root): `"nixpkgs-22.05pre337993.e6df26a654b, nixos-21.05.4470.3b422991781"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

But `nix-channel --list` only showed `nixpkgs` for root user:
```
$ sudo -i nix-channel --list
nixpkgs https://nixos.org/channels/nixpkgs-unstable
```

Even though it wasn't explicitly listed, I could still remove the `nixos` channel for root!? There's still a bug here somewhere:
```
$ sudo -i nix-channel --remove nixos
uninstalling 'nixos-21.05.4470.3b422991781'
building '/nix/store/j3ay0bx67j065rnpmmwj3fsjl17izqcs-user-environment.drv'...
```

This fixed my issue.
