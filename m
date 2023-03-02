From: "kindrowboat" <kindrowboat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-unstable: console.font reset to default font at end of boot
Date: Thu, 02 Mar 2023 21:06:39 +0000
Message-ID: <219239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219239
X-GitHub-Login: kindrowboat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
My laptop has an HDPI monitor, so I set a larger font to help with eye-strain.
```
  console = {
    earlySetup = true;
    font = "${pkgs.terminus_font}/share/consolefonts/ter-132n.psf.gz";
    packages = with pkgs; [ terminus_font ];
    keyMap = "us";
  };
```
This has worked in the past, but after a recent upgrade, I see the font get set for a brief second, but then it gets set back to the default smaller font. If I run `sudo systemctl restart systemd-vconsole-setup.service` after start-up, the font does get set properly, so I think something else must be running afterwards to reset it.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Add to nix configuration:
  ```
   console = {
    earlySetup = true;
    font = "${pkgs.terminus_font}/share/consolefonts/ter-132n.psf.gz";
    packages = with pkgs; [ terminus_font ];
    keyMap = "us";
  };
  ```
2. Run `sudo nixos-rebuild switch`
3. Restart computer
4. Notice font start small, get large, and then get small again

### Expected behavior
Font starts small during boot, changes to the larger set font, and stays that size.

### Screenshots
![output1_6](https://user-images.githubusercontent.com/777773/222568656-6edbd52e-56ee-485b-bb9e-82554bf0a643.gif)

![output2](https://user-images.githubusercontent.com/777773/222568763-32c4f0e2-f8b5-47cb-b6e8-833a1eb0ae71.gif)

### Additional context
This was working as expected before an upgrade.

### Notify maintainers
@lilyinstarlight

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
kindrobot@framework2 ~/w/nix-config (main)> nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.2.1, NixOS, 23.05 (Stoat), 23.05.20230228.68196a6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/219239
