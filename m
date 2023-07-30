From: "NovaViper" <NovaViper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Prusa-Slicer Printables.com integration is broken
Date: Sun, 30 Jul 2023 23:04:54 +0000
Message-ID: <246261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/246261
X-GitHub-Login: NovaViper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The `prusa-slicer` package v2.6.0 does not correctly integrate with Printables. The printables.com integration fails with every single model; all downloads fail when attempting it and results in a 0kb file created onto my computer.

### Steps To Reproduce
1. Open PrusaSlicer
2. Go to Printables.com.
3. Try to open any model in PrusaSlicer with the "Open in PrusaSlicer" button
Example: [Fabric coasters model page](https://www.printables.com/model/230771-fabric-coasters/files)
direct PS link: `prusaslicer://open?file=https%3A%2F%2Ffiles.printables.com%2Fmedia%2Fprints%2F230356%2Fstls%2F2096125_9cfc404b-0edb-4c30-a332-5ae014742d16%2Fmodular__004___x1x2.stl`
5. Immediately greeted with `Loading of a ZIP archive on path /home/novaviper/Downloads/fabric-coasters-model_files.zip has failed.` (or `Failed to load model` if imported a model directly) and the model not opening up within the slicer

### Expected behavior
The slicer should just download the files/folders just fine with no error

### Screenshots
What the buttons look like on Printables
![image](https://github.com/NixOS/nixpkgs/assets/7191115/ef9133da-e55f-4da0-a549-85f87f522713)
The error
![image](https://github.com/NixOS/nixpkgs/assets/7191115/71447570-4196-4dfa-bbd4-a28b2721fd7e)

### Additional context
In [this issue](https://github.com/prusa3d/PrusaSlicer/issues/10948), it maybe related to how the package maintainers have packaged the dependencies because a very similar issue occurred with the ArchLinux packaged version and it was deemed to be specific to the distro version of the program (and not the AppImage version). However I actually can't confirm this because I can't get the [AppImage](https://github.com/prusa3d/PrusaSlicer/releases/tag/version_2.6.0) to run correctly on NixOS. I can get it to run with `appimage-run` but unfortunately can't get the desktop integration to work (running the desktop files it creates results in a "file not found" error).

### Notify maintainers

@Moredread
@tweber

### Metadata
```console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.41, NixOS, 23.11 (Tapir), 23.11.20230729.e6ab469`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/9xpvg56sk83p217x1ws6a42ga07mip2d-source`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/246261
