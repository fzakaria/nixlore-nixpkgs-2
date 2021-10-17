From: "lukego" <lukego@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rstudio 404
Date: Sun, 17 Oct 2021 08:32:04 +0000
Message-ID: <141954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141954
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

RStudio (`nixpkgs.rstudio`) fails to build from nixpkgs master with a 404 on downloading sources.

### Steps To Reproduce
Steps to reproduce the behavior:
```console
$ NIX_PATH=nixpkgs=https://github.com/nixos/nixpkgs/archive/master.tar.gz nix-shell -p rstudio
these derivations will be built:
  /nix/store/g2mwvcw2jdymj769g387m1vhj4wj0q12-source.drv
  /nix/store/j3hiw8wxqxi1bhqi64x6ljwyf7d419rm-RStudio-1.4.1717.drv
building '/nix/store/g2mwvcw2jdymj769g387m1vhj4wj0q12-source.drv'...

trying https://github.com/rstudio/rstudio/archive/1.4.1717.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   125  100   125    0     0   1644      0 --:--:-- --:--:-- --:--:--  1644
  0    14    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404
error: cannot download source from any mirror
builder for '/nix/store/g2mwvcw2jdymj769g387m1vhj4wj0q12-source.drv' failed with exit code 1
cannot build derivation '/nix/store/j3hiw8wxqxi1bhqi64x6ljwyf7d419rm-RStudio-1.4.1717.drv': 1 dependencies couldn't be built
error: build of '/nix/store/j3hiw8wxqxi1bhqi64x6ljwyf7d419rm-RStudio-1.4.1717.drv' failed
```
### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 nix-shell -p nix-info --run "nix-info -m"
these paths will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/pybf1zwa09n15lc2dgnbpnm3a8jwiraq-nix-info
copying path '/nix/store/pybf1zwa09n15lc2dgnbpnm3a8jwiraq-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.14.1, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.15`
 - channels(luke): `""`
 - nixpkgs: `/home/luke/git/nixpkgs`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: rstudio
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/141954
