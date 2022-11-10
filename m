From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't start chromium without `--use-gl=desktop` on raspberry pi 3 (aarch64): `ContextResult::kTransientFailure: Failed to send GpuControl.CreateCommandBuffer. `
Date: Thu, 10 Nov 2022 09:14:48 +0000
Message-ID: <200497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/200497
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When opening chromium on a raspberry pi running lxqt (x11), the window gets all white. In journalctl I get some errors (see pictures) in `journalctl -e`, notably:
```
ContextResult::kTransientFailure: Failed to send GpuControl.CreateCommandBuffer. 
```
However, if I run chromium with `--use-gl=desktop` then it works as expected! One should also be able to use as a workaround:
```
(chromium.override {
      commandLineArgs = [
        "--use-gl=desktop"
      ];
    })

```

### Steps To Reproduce
Steps to reproduce the behavior: I created a flake [here](https://gist.github.com/tobiasBora/8fa251d169af567fe258cffe9e048054).
1. Prepare an sdcard for the raspberry pi 3. To make it work on a x86_64 laptop, enable binfmt; on NixOs it's `boot.binfmt.emulatedSystems = [ "aarch64-linux" ];`. Then run
```
$ nix build 'git+https://gist.github.com/tobiasBora/8fa251d169af567fe258cffe9e048054?ref=main#nixosConfigurations.lxqtSdcard.config.system.build.sdImage' 
```
3. Insert your sdcard, and burn the image on it:
```
dd if=result/sd-image/nixos-sd-image-22.11.20221107.667e558-aarch64-linux.img of=YOURSDCARD bs=4M
```
4. Insert the card in your raspberry pi (tested with model 3b), start it and open chromium.


### Expected behavior

Chromium should not crash.

### Screenshots


![image](https://user-images.githubusercontent.com/2164118/201048466-db38f119-71bd-40d8-b4e3-518a9249f54c.png)

![image](https://user-images.githubusercontent.com/2164118/201048539-c2d54c1f-0a9e-43e0-ac50-8559d4839eb8.png)

![image](https://user-images.githubusercontent.com/2164118/201048581-d272d3af-59cf-4156-8c6d-4b3b6c42c31a.png)


### Additional context
Maybe related to:
- https://groups.google.com/g/linux.debian.bugs.dist/c/x2tCitQ0wMc
- https://github.com/NixOS/nixpkgs/issues/192599

### Notify maintainers

@primeos @thefloweringash

---
GitHub: https://github.com/NixOS/nixpkgs/issues/200497
