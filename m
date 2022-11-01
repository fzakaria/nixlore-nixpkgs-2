From: "moritzschaefer" <moritzschaefer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: X-server crashes on updating xrandr config using muxless nvidia card with external screen
Date: Tue, 01 Nov 2022 18:26:31 +0000
Message-ID: <199024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199024
X-GitHub-Login: moritzschaefer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Using my muxless-GPU Thinkpad with an external screen (no matter whether it's connected to HDMI or USB-C), my XServer crashes when I update my screen-configuration using xrandr/arandr AFTER I enabled a second screen.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Buy a muxless-GPU laptop (e.g. a modern thinkpad) and install NixOS
2. Plug in a monitor
3. Enable the external port using `xrandr --setprovideroutputsource NVIDIA-G0 modesetting`
4. Enable the external screen (e.g. `xrandr --output DP-1-2.2 --auto`) <- This one still works and the monitor behaves as expected
5. Change the screen configuration (e.g. xrandr --output DP-1-2.2 --off) <- This one crashes the XServer. I have not yet found an xrandr command that works in this situation.

### Expected behavior
- xrandr configuration modifications should work with XServer surviving
- A usable debug output in `/var/log/X.0.log.old` (unfortunately, there is no error/warning message)

### Additional context
Related to previous issues #165188 and #189378

### Notify maintainers
@erplsf, @thiagokokada, @GoogleBot42

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.72, NixOS, 22.05 (Quokka), 22.05.20221026.e6e675c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"nixos-22.05"`
 - channels(moritz): `"nixos-22.05"`
 - nixpkgs: `/nix/store/d5c6h5p16jg2rna7db5y4s3y19dmwvx6-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/199024
