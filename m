From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tor-browser-bundle-bin segmentation fault
Date: Wed, 17 Nov 2021 15:25:40 +0000
Message-ID: <146401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146401
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
tor-browser crashes with a segmentation fault immediately after startup

### Steps To Reproduce
Steps to reproduce the behavior:
1. Add nixpkgs-unstable to avoid 404 download errors: `nix-channel --add https://nixos.org/channels/nixpkgs-unstable nixpkgs-unstable`
2. Update channels: `nix-channel --update`
3. Add nixpkgs-unstable to configuration.nix
```
 nixpkgs = {
      config = {
        packageOverrides = pkgs: {
          unstable = import <nixpkgs-unstable> {
            config = config.nixpkgs.config;
          };
      };
   };
```
4. Install tor-browser-bundle-bin with home-manager:
```
home-manager = {
    users.ch = { pkgs, ... }: {
      home = {
        packages = with pkgs; [
          unstable.tor-browser-bundle-bin
        ]
      };
   };
};
```
5. `nixos-rebuild switch --upgrade`
6. Start tor-browser
```
> tor-browser
fatal allocator error: invalid uninitialized allocator usage
Redirecting call to abort() to mozalloc_abort

fish: Job 1, 'tor-browser' terminated by signal SIGSEGV (Address boundary error)
```
### Expected behavior
tor-browser should start without crashing

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
I am using Wayland/Sway with pipewire audio. I have tried without any effect to
- set MOZ_ENABLE_WAYLAND to 1
- switch between wayland and x11 for GDK_BACKEND
- disable pipewire and enable pulseaudio

in fish and bash .

### Notify maintainers
@offline @matejc @thoughtpolice @joachifm @hax404 @KarlJoad

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.79, NixOS, 21.05.4116.46251a79f75 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"home-manager-21.05, nixos-21.05.4116.46251a79f75, nixos-hardware, nixpkgs-unstable-21.11pre330734.5cb226a06c4"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/146401
