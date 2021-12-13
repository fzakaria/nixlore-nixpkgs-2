From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: torbrowser fails to download
Date: Mon, 13 Dec 2021 00:18:56 +0000
Message-ID: <150492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150492
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
curl 404
```
> nix-shell -I nixpkgs=channel:nixpkgs-unstable -p torbrowser                                                                      
these 2 derivations will be built:
  /nix/store/6gskb126cadrngc1r5ic3hnv4dfgmkrl-tor-browser-linux64-11.0_en-US.tar.xz.drv
  /nix/store/bwswcm2xqmgrd44b6v2pjxhp25d1f9pk-tor-browser-bundle-bin-11.0.drv
building '/nix/store/6gskb126cadrngc1r5ic3hnv4dfgmkrl-tor-browser-linux64-11.0_en-US.tar.xz.drv'...

trying https://dist.torproject.org/torbrowser/11.0/tor-browser-linux64-11.0_en-US.tar.xz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404

trying https://tor.eff.org/dist/torbrowser/11.0/tor-browser-linux64-11.0_en-US.tar.xz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404
error: cannot download tor-browser-linux64-11.0_en-US.tar.xz from any mirror
error: builder for '/nix/store/6gskb126cadrngc1r5ic3hnv4dfgmkrl-tor-browser-linux64-11.0_en-US.tar.xz.drv' failed with exit code 1;
       last 10 log lines:
       >                                  Dload  Upload   Total   Spent    Left  Speed
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 404
       >
       > trying https://tor.eff.org/dist/torbrowser/11.0/tor-browser-linux64-11.0_en-US.tar.xz
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 404
       > error: cannot download tor-browser-linux64-11.0_en-US.tar.xz from any mirror
       For full logs, run 'nix log /nix/store/6gskb126cadrngc1r5ic3hnv4dfgmkrl-tor-browser-linux64-11.0_en-US.tar.xz.drv'.
error: 1 dependencies of derivation '/nix/store/bwswcm2xqmgrd44b6v2pjxhp25d1f9pk-tor-browser-bundle-bin-11.0.drv' failed to build
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix-shell -I nixpkgs=channel:nixpkgs-unstable -p torbrowser`

### Notify maintainers
@offlinehacker @matejc @thoughtpolice @joachifm @hax404 @KarlJoad

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.0, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4`
 - channels(root): `"nixos-21.11pre301044.87807e64a5e, nixos-hardware"`
 - channels(evils): `"home-manager, nixpkgs-22.05pre337993.e6df26a654b"`
 - nixpkgs: `/home/evils/.nix-defexpr/channels/nixpkgs`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
  torbrowser
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/150492
