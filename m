From: "lucc" <lucc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nixos-rebuild build` hides the exit code of `nix build`
Date: Wed, 16 Jun 2021 09:30:01 +0000
Message-ID: <127062.c862205180@nixpkgs.nixlore.dev>
In-Reply-To: <127062@nixpkgs.nixlore.dev>
References: <127062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127062#issuecomment-862205180
X-GitHub-Login: lucc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to run `bash -x $(which nixos-rebuild) build` and follow the trail starting from [this very unique line](https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh#L459):
```
+ echo 'building the system configuration...'
building the system configuration...
+ '[' build = switch -o build = boot ']'
+ '[' build = test -o build = build -o build = dry-build -o build = dry-activate ']'
+ [[ -z git+file:///home/luc/src/nixos ]]
++ nixFlakeBuild 'git+file:///home/luc/src/nixos#nixosConfigurations."yoga".config.system.build.toplevel'
++ '[' -z '' ']'
++ nix build 'git+file:///home/luc/src/nixos#nixosConfigurations."yoga".config.system.build.toplevel' --out-link /tmp/nixos-rebuild.qDAyqg/result
warning: Git tree '/home/luc/src/nixos' is dirty
error: attribute 'environment.systemPackages' already defined at /nix/store/jkj3j4ay2nxfcfa6pkx2v85pgjvc6alw-source/zsh.nix:12:3

       at /nix/store/jkj3j4ay2nxfcfa6pkx2v85pgjvc6alw-source/zsh.nix:13:3:

           12|   environment.systemPackages = with pkgs; [];
           13|   environment.systemPackages = with pkgs; [
             |   ^
           14|     zsh-completions
(use '--show-trace' to show detailed location information)
++ readlink -f /tmp/nixos-rebuild.qDAyqg/result
+ pathToConfig=/tmp/nixos-rebuild.qDAyqg/result
+ '[' build = switch -o build = boot ']'
+ copyToTarget /tmp/nixos-rebuild.qDAyqg/result
+ '[' '' = '' ']'
+ '[' build = switch -o build = boot -o build = test -o build = dry-activate ']'
+ '[' build = build-vm ']'
+ cleanup
+ for ctrl in "$tmpDir"/ssh-*
+ ssh -o 'ControlPath=/tmp/nixos-rebuild.qDAyqg/ssh-*' -O exit dummyhost
+ true
+ rm -rf /tmp/nixos-rebuild.qDAyqg
```

In [line 472](https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh#L472) it calls `nixFlakeBuild` and then in [line 219](https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh#L219) it executes `nix build 'git+file:///home/luc/src/nixos#nixosConfigurations."yoga".config.system.build.toplevel' --out-link /tmp/nixos-rebuild.qDAyqg/result` which fails with exit code 1 when I run it by hand but here the exit code seems to be ignored for some magic reason even though we have `set -e` in [line 5](https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh#L5)
