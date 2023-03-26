From: "deftdawg" <deftdawg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hdhomerun_config cannot see HDHR-US (libhdhomerun)
Date: Sun, 26 Mar 2023 01:38:31 +0000
Message-ID: <223177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223177
X-GitHub-Login: deftdawg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I have a HDHomeRun Dual (HDHR-US), `libhdhomerun` / `hdhomerun_config discover` is not able to see the device at all, though the device is accessible from a web browser and ping-able from the same machine.

![image](https://user-images.githubusercontent.com/4991612/227750154-0730bf22-1922-47d2-9044-35f5b9cf2555.png)

The device is operational as shown by `hdhomerun_config` running on an KDE Neon (Ubuntu) machine in the bottom half of this screenshot:
![image](https://user-images.githubusercontent.com/4991612/227750265-99d4e35e-4762-44e8-959f-f847ab303f4a.png)

I can also stream with it to both Android and IOS devices on the same network.


### Steps To Reproduce
Steps to reproduce the behavior:
1. add `libhdromerun` to pkgs in nixos/configuration.nix
2. rebuild
3. run `hdhomerun_config discover`

### Expected behavior

See bottom half of second screenshot where the HDHR device is discovered and it's `device_id` and IP are displayed.

### Notify maintainers
@titanous 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[deftdawg@nixos:~/source]$ nix-shell -p nix-info --run "nix-info -m"
these 3 paths will be fetched (0.63 MiB download, 9.25 MiB unpacked):
  /nix/store/m6pqvzyprlr073z4v2q59wdi7ga8g5qd-file-5.43
  /nix/store/qy5mvspgxdrpcmzyv7rgwfzhb5mqj31q-gnumake-4.3
  /nix/store/vy1gljyx0hx57bjnsyj05g3xw1bm2v6m-stdenv-linux
copying path '/nix/store/m6pqvzyprlr073z4v2q59wdi7ga8g5qd-file-5.43' from 'https://cache.nixos.org'...
copying path '/nix/store/qy5mvspgxdrpcmzyv7rgwfzhb5mqj31q-gnumake-4.3' from 'https://cache.nixos.org'...
copying path '/nix/store/vy1gljyx0hx57bjnsyj05g3xw1bm2v6m-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.2.7, NixOS, 22.11 (Raccoon), 22.11.3299.9ef6e7727f4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `"nixos-22.11"`
 - channels(deftdawg): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/223177
