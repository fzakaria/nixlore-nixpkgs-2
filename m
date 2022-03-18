From: "wh0" <wh0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: can't build mime-types in stable 21.11
Date: Fri, 18 Mar 2022 06:56:19 +0000
Message-ID: <164680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/164680
X-GitHub-Login: wh0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I'm trying to use nix to build nix in a different store path. In the 21.11 nixpkgs, that involves building python3, which involves downloading mime-types. The URL it uses `https://mirrors.kernel.org/gentoo/distfiles/mime-types-9.tar.bz2` is rotted, and I've tried a few things:

- the url in the expression https://github.com/NixOS/nixpkgs/blob/nixos-21.11/pkgs/data/misc/mime-types/default.nix#L7 doesn't use `mirror://gentoo`, so setting NIX_MIRRORS_gentoo doesn't help
- the other listed mirrors for gentoo don't have that file anymore either
- the hashed mirror system makes it skip the postFetch hook that unpacks it, which makes it fail as well

### Steps To Reproduce
Steps to reproduce the behavior:
1. set nixpkgs channel to stable 21.11
2. `NIX_STORE_DIR=/tmp/nix/store nix-build '<nixpkgs>' -A nix`

### Expected behavior
mime-types-9 builds

### Screenshots
```
$ nix-build /tmp/nix/store/wzirvd0qi20v7fw42vdcbpsyb3lin7wn-mime-types-9.drv                                                                                                                                             
warning: binary cache 'https://cache.nixos.org' is for Nix stores with prefix '/nix/store', not '/tmp/nix/store'
these derivations will be built:
  /tmp/nix/store/wzirvd0qi20v7fw42vdcbpsyb3lin7wn-mime-types-9.drv
building '/tmp/nix/store/wzirvd0qi20v7fw42vdcbpsyb3lin7wn-mime-types-9.drv'...

trying https://mirrors.kernel.org/gentoo/distfiles/mime-types-9.tar.bz2
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404
error: cannot download mime-types-9 from any mirror
builder for '/tmp/nix/store/wzirvd0qi20v7fw42vdcbpsyb3lin7wn-mime-types-9.drv' failed with exit code 1
error: build of '/tmp/nix/store/wzirvd0qi20v7fw42vdcbpsyb3lin7wn-mime-types-9.drv' failed
```
hashed mirror attempt:
```
$ NIX_HASHED_MIRRORS='http://localhost:9988' nix-build /tmp/nix/store/wzirvd0qi20v7fw42vdcbpsyb3lin7wn-mime-types-9.drv
warning: binary cache 'https://cache.nixos.org' is for Nix stores with prefix '/nix/store', not '/tmp/nix/store'
these derivations will be built:
  /tmp/nix/store/wzirvd0qi20v7fw42vdcbpsyb3lin7wn-mime-types-9.drv
building '/tmp/nix/store/wzirvd0qi20v7fw42vdcbpsyb3lin7wn-mime-types-9.drv'...

trying http://localhost:9988/sha256/0gyla4wfiaccs0qh0hw7n08kdpnkkssglcg0z2jblb2lsdr4qna0
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 15524  100 15524    0     0  6737k      0 --:--:-- --:--:-- --:--:-- 14.8M
builder for '/tmp/nix/store/wzirvd0qi20v7fw42vdcbpsyb3lin7wn-mime-types-9.drv' failed to produce output path '/tmp/nix/store/g03q34vqbzbs9n298fiai1d9a6xv8al3-mime-types-9'
error: build of '/tmp/nix/store/wzirvd0qi20v7fw42vdcbpsyb3lin7wn-mime-types-9.drv' failed
```
### Additional context
in unstable nixpkgs, mime-types is replaced with mailcap

### Notify maintainers

@peterhoeg @SuperSandro2000 , if I may

### Metadata
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.90+, Debian GNU/Linux, 11 (bullseye)`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.7`
find: '/nix/var/nix/profiles/per-user': No such file or directory
```
beware, it's actually nix-bin from debian, and /nix doesn't exist

---
GitHub: https://github.com/NixOS/nixpkgs/issues/164680
