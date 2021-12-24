From: "ony" <ony@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-option does not support flakes
Date: Fri, 24 Dec 2021 12:11:26 +0000
Message-ID: <97855.c1000815005@nixpkgs.nixlore.dev>
In-Reply-To: <97855@nixpkgs.nixlore.dev>
References: <97855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97855#issuecomment-1000815005
X-GitHub-Login: ony
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another symptom of this is:
```sh
nixos-option hardware.cpu.intel.updateMicrocode
```
```
terminate called after throwing an instance of 'nix::ThrownError'
  what():  The option `xdg.portal.wlr' does not exist. Definition values:
- In `/etc/nixos/configuration.nix':
    {
      enable = true;
    }
zsh: abort (core dumped)  nixos-option hardware.cpu.intel.updateMicrocode
```

 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.81, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4`
 - channels(root): `"nixos-21.05.4481.c5f1ee98224"`
 - channels(nikolay): `"nixpkgs-unstable-21.11pre310022.14b0f20fa1f"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

After fixing/updating channel to match system one.

I suspect that it should be possible to work-around it with a wrapper like
```nix
let
  nixosOptionsWrapper = pkgs.writeShellScriptBin "home-manager" ''
    exec ${pkgs.nixos-options}/bin/nixos-options -I "nixpkgs=$(nix flake metadata nixpkgs --json | ${pkgs.jq}/bin/jq -r '.path')" "$@"
  '';
```
*(Not tried yet. I had such one for home-manager before switched it to Flakes completely)*
