From: "moritzschaefer" <moritzschaefer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: After upgrading to 22.11 (nix flakes), nvidia in sync mode leads to notebook screen turned off
Date: Wed, 07 Dec 2022 10:33:58 +0000
Message-ID: <204969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204969
X-GitHub-Login: moritzschaefer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Previously, I was able to use both my laptop and an external screen using nvidia sync mode (hardware.nvidia.prime.sync.enable = lib.mkForce true;).

After upgrading to 22.11, when using sync-mode, my notebook screen turns off completely (black screen, no backlighting) during boot/X-Server startup, while the external monitor works fine. Consequently, `xrandr` does not list my notebook screen (usually eDP-1) in this setting.

I tried booting with the external screen plugged in and plugged off, but in neither case the notebook screen remains on. 

Note: I have a muxless GPU, which complicates the whole process from the start (see this PR https://github.com/NixOS/nixpkgs/pull/165188)


### Additional context

I have a muxless Nvidia GPU (Thinkpad X1 Extreme Gen. 4), which complicates the whole process from the start (see this PR https://github.com/NixOS/nixpkgs/pull/165188)


### Notify maintainers
@GoogleBot42 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[I] moritz@mopad ~> nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.81, NixOS, 22.11 (Raccoon), 22.11.20221203.2d10e73`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `"nixos-22.05"`
 - channels(moritz): `"nixos-22.05"`
 - nixpkgs: `/nix/store/ki9ncarill7zk1dcfxhmkzsgkc1vy425-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/204969
