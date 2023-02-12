From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Packages.grpcio: Build does not honour parallelism settings
Date: Sun, 12 Feb 2023 18:21:04 +0000
Message-ID: <216039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216039
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Building `python3Packages.grpcio` uses more (`nproc --all`) threads than it should (i.e. 2 if `--cores 2` / `nix.settings.cores = 2`).

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix-build -A python3Packages.grpcio --cores 2`
2. Cry as the build will use way more than 2 cores.

### Expected behavior
Build should honour `NIX_BUILD_CORES` properly.

### Screenshots
This was with `--cores 1`. This does not in fact use just 1 thread. :smiling_face_with_tear:.
![image](https://user-images.githubusercontent.com/23431373/218329302-3580b8c1-f868-4fc5-a7d3-1fd90a055a2f.png)

### Additional context
Happens on master (0e2ed40a8b6ccfcefad3fc6f5192ed38a9a9d995) and 22.11.

### Notify maintainers
@SuperSandro2000 

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.89-xanmod1, NixOS, 22.11 (Raccoon), 22.11.2050.cc4bb87f545`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(bt1cn): `"unstable"`
 - channels(root): `"nixos-22.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/216039
