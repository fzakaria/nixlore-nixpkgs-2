From: "mebubo" <mebubo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [20.09] dependencies of fetchurl are not in the binary cache, causing a lengthy rebuild of coreutils, curl etc
Date: Sat, 06 Mar 2021 23:05:18 +0000
Message-ID: <115299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115299
X-GitHub-Login: mebubo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The nixos-20.09 channel is currently at https://github.com/NixOS/nixpkgs/commit/1ac507ba981970c8e864624542e31eb1f4049751

With this state of the channel, updating a system with `systemPackages` containing e.g. `google-chrome-stable` (relies on fetchurl to retrieve the .deb file) triggers the following rebuild:

```
these derivations will be built:
  /nix/store/83vicchl2h6by2n0wi1sf6r7ksiysjjv-coreutils-8.31.drv
  /nix/store/dvn13hwx2hxp12gy248h5517wvqyfiz6-openssl-1.1.1j.drv
  /nix/store/4m8d3rx5vmmwsrj4jap05akgny0710fx-nghttp2-1.41.0.drv
  /nix/store/gw92af1pvs18df8cyvi435x4bjlqi3kb-libkrb5-1.18.drv
  /nix/store/jv1wmaarj80hr073hd7x806381gds41z-libssh2-1.9.0.drv
  /nix/store/rx6sirqy83si88x5w9x14fakpv2kmdfa-curl-7.74.0.drv
  /nix/store/azmnb7qc4g8vwg0bpni2mk7fshnqzfhh-example.com.drv
building '/nix/store/83vicchl2h6by2n0wi1sf6r7ksiysjjv-coreutils-8.31.drv'...
[...]
```

Building the above derivations takes a substantial amount of time on slow machines.

I have never observed this in the past with the nixos-20.09 channel and the same system config. (In general, system rebuilds tracking the channel almost never trigger lengthy rebuilds with this config, that's why I thought it may deserve filing an issue.)

Here is a minimal example with a dummy derivation; leads to the same exact rebuild as above:

```
let

    nixpkgs = builtins.fetchTarball {
        url = "https://github.com/NixOS/nixpkgs/archive/1ac507ba981970c8e864624542e31eb1f4049751.tar.gz";
        sha256 = "1r05lrkvmjhygpmxj4h0rmvz53c7zmy5lff5az09bi1nwqm1xr42";
    };

    pkgs = import nixpkgs {};

in

    pkgs.fetchurl {
        url = "https://example.com";
        sha256 = "1111111111111111111111111111111111111111111111111111";
    }
```

Edit: rearranged for clarity.
Edit2: reword.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/115299
