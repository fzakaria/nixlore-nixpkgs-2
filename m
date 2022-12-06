From: "TheOddler" <TheOddler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Bottles: Downloaded file [runtime.tar.gz] looks corrupted.
Date: Tue, 06 Dec 2022 13:52:59 +0000
Message-ID: <204786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204786
X-GitHub-Login: TheOddler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When using [Bottles](https://usebottles.com/) at first startup it tries to download some runtime, but seems to fail.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install `bottles`
2. Start it
3. Click next, next, install
4. It's stuck at "Downloading" forever

### Expected behavior

It actually downloads the required runtime.

### Screenshots

![image](https://user-images.githubusercontent.com/1831376/205929419-f1c90552-5843-44c0-902d-b18f3c2d5a60.png)

When running `bottles` through the console I can see some additional info, and it shows:
```
13:48:04 (ERROR) Source cksum: [1747a350e92bd1e82d4d4e8ae617deeb] downloaded: [c68c5c8df840a5c70bcfec32514e3af0] 
13:48:08 (ERROR) Removing corrupted file [runtime.tar.gz]. 
13:48:12 (ERROR) Extraction failed! Archive ends earlier than expected. 
13:48:16 (WARNING) No runtime found. 
13:48:19 (INFO) Installing component: [runtime-0.5]. 
Downloading runtime.tar.gz: 100% [==================================================>

13:48:23 (INFO) Renaming [runtime.tar.gz] to [runtime.tar.gz]. 
13:48:23 (ERROR) Downloaded file [runtime.tar.gz] looks corrupted. 
13:48:27 (ERROR) Source cksum: [1747a350e92bd1e82d4d4e8ae617deeb] downloaded: [c68c5c8df840a5c70bcfec32514e3af0] 
13:48:30 (ERROR) Removing corrupted file [runtime.tar.gz]. 
13:48:34 (ERROR) Extraction failed! Archive ends earlier than expected. 
13:48:38 (WARNING) No runtime found. 
13:48:42 (INFO) Installing component: [runtime-0.5]. 
Downloading runtime.tar.gz: 100% [==================================================>

13:48:46 (INFO) Renaming [runtime.tar.gz] to [runtime.tar.gz]. 
13:48:46 (ERROR) Downloaded file [runtime.tar.gz] looks corrupted. 
...
```
This repeats forever.

### Additional context

Nothing, I think?

### Notify maintainers

@psydvl @SCOTT-HAMILTON

### Metadata
```console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.80, NixOS, 22.11 (Raccoon), 22.11.466.596a8e828c5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `"home-manager-22.11.tar.gz, nixos-22.11, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/204786
