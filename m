From: "Ashvith10" <Ashvith10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `blackbox-terminal` is using way too much memory
Date: Fri, 22 Sep 2023 16:14:33 +0000
Message-ID: <256721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256721
X-GitHub-Login: Ashvith10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`blackbox-terminal` is using too much memory, and all of this gets filled in within minutes. Initially on starting, it takes about 68.7 MB, and after a few minutes of usage, spikes up to about 5.0 GB!

### Steps To Reproduce
Steps to reproduce the behavior:
1. Open `blackbox-terminal`
2. Run a few commands (ex: vim, top, ssh, etc)
3. Terminal will become incredibly slow, hog about 70-75% of the memory and crash

### Expected behavior
Terminal apps shouldn't need so much memory

### Screenshots

Here's the screenshot for `top`:
![Screenshot from 2023-09-22 21-37-27](https://github.com/NixOS/nixpkgs/assets/113123021/252d3795-4b8e-4557-aa0a-91513b356fae)

I am not sure if this is related to the problem, but for some reason, Sixel support is enabled on a disabled option, possibly from the old cache from the previous installation. Could this perhaps be the reason for hogging memory?

![image](https://github.com/NixOS/nixpkgs/assets/113123021/955cef1f-cdf6-4423-99d7-675e00bc2f72)

### Additional context
\-

### Notify maintainers
@chuangzhu
@PJungkamp 
@AndersonTorres 
@tfmoraes 
@schuelermine 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.53, NixOS, 23.11 (Tapir), 23.11pre526521.970a59bd19ef`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - channels(ashvith): `""`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/256721
