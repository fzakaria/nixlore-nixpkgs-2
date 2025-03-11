From: "SPFabGerman" <SPFabGerman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging Request: Tuxedo Control Center
Date: Tue, 11 Mar 2025 20:24:05 +0000
Message-ID: <132206.c2715623686@nixpkgs.nixlore.dev>
In-Reply-To: <132206@nixpkgs.nixlore.dev>
References: <132206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132206#issuecomment-2715623686
X-GitHub-Login: SPFabGerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sund3RRR I just tried out your flake and for the most part it works really great, so thank you for that work! However I did notice some slight inconveniences, that should probably be adressed:
- When building NixOS, simply setting `hardware.tuxedo-control-center.enable = true;` was not enough. I had to set  `hardware.tuxedo-control-center.package = tuxedo-nixos.packages.x86_64-linux.default;` too. Otherwise `nixos-rebuild` complained that `pkgs.tuxedo-control-center` (inside of `modules/tuxedo-control-center.nix`) was missing. This is probably because the overlay is never defined in the module itself.
- During build `nodejs-14.21.3` had to be built from source, which took a really long time. I don't know why or if this is intended. I also don't see a reason why `nodejs` has to have an overlay with `nodejs-14.21.3`. It may be better to simply pass on `nodejs-14.21.3` as an argument to `callPackage`, like you already do with `electron`. But I could be missing something here.
- ~~Right now, the `tccd` daemon spams in a lot of error messages into the system log (once every 2 seconds or so): `Can't open display --current` and `Failed executing onWork() => Error: Command failed: export XAUTHORITY= && xrandr -q -display  --current`.~~ (Doing a bit more research, this actually seem to be a bug in TCC, see also https://github.com/tuxedocomputers/tuxedo-control-center/issues/380.)
I also see a lot of errors `Async Exec CMD failed:  Error: Command failed: which nvidia-smi`, `/bin/sh: line 1: which: command not found`. (One about every 5 seconds, if TCC is currently open.) Seems like somewhere in the code the commands should be replaced with absolute nix-store paths, so that `tccd` knows which program to call. (I have a dedicated Nvidia GPU and use X11. I don't know if these error messages appear under other conditions too.)
- In the GUI the dGPU Frequency and Power values are sometimes not available. I don't really know why, though. A bit of experimentation has shown that these values are missing, if I recently used the `nvidia-smi` command. But this could also be a bug of TCC itself and not of the flake, I haven't tested this much yet.
