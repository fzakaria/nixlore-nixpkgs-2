From: "ihgann" <ihgann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: p4 hash mismatch on 21.05, 21.11, unstable
Date: Fri, 07 Jan 2022 17:43:33 +0000
Message-ID: <153881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153881
X-GitHub-Login: ihgann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

It seems there is a hash mismatch on `p4`. The current is using channel 21.05, but this is consistent in 21.11 and `unstable` as well (although `unstable` has a different version, but the hash mismatch exists there too).

### Steps to reproduce

```fish
> nix-shell -p p4                                                144ms  Fri 07 Jan 2022 05:40:09 PM UTC
these 2 derivations will be built:
  /nix/store/nrpkd1jgis6rvf0ff8lqg21iq49mplib-helix-core-server.tgz.drv
  /nix/store/pqglqbsnfhzk24bcgyxfqlbhg3rwbn59-p4-2020.1.2007551.drv
building '/nix/store/nrpkd1jgis6rvf0ff8lqg21iq49mplib-helix-core-server.tgz.drv'...

trying https://cdist2.perforce.com/perforce/r20.1/bin.linux26x86_64/helix-core-server.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 15.1M  100 15.1M    0     0  25.4M      0 --:--:-- --:--:-- --:--:-- 25.4M
error: hash mismatch in fixed-output derivation '/nix/store/nrpkd1jgis6rvf0ff8lqg21iq49mplib-helix-core-server.tgz.drv':
         specified: sha256-HiCJP4+d4ySkgNnxVYqKufbR2o9XfRcIMvfmjwZayVM=
            got:    sha256-uEmewtcYUJbvDQ06JWJGMkyMZo7q5pl+MRpnVbdSYDM=
error: 1 dependencies of derivation '/nix/store/pqglqbsnfhzk24bcgyxfqlbhg3rwbn59-p4-2020.1.2007551.drv' failed to build
```

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```fish
> nix-shell -p nix-info --run "nix-info -m"                     1762ms  Fri 07 Jan 2022 05:40:11 PM UTC
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/ygpifz5jrygl1qj8isnyjnc6kxsxj7m0-nix-info
copying path '/nix/store/ygpifz5jrygl1qj8isnyjnc6kxsxj7m0-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.4, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.5pre20211126_55275fc`
 - channels(ihgann): `""`
 - channels(root): `"nixos-21.05.4709.88579effa7e, nixos-unstable-22.05pre343944.ff377a78794"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/153881
