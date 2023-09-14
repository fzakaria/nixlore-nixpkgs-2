From: "eyduh" <eyduh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Waydroid fails on Pinephone under Cage due to binderfs error
Date: Thu, 14 Sep 2023 01:04:28 +0000
Message-ID: <255048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255048
X-GitHub-Login: eyduh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Waydroid fails to start on NixOs 23.11, on a Pinephone under cage due to binderfs failing.

### Steps To Reproduce
Steps to reproduce the behavior:
1. setup nixos with
```
...
  virtualisation.waydroid.enable = "true";
...
```
2. `sudo waydroid init -s GApps -f` let it finish
3. add cage as the compositor:
```
...
  services.cage = {
    enable = true;
    user = "alice";
    program = "{pkgs.waydroid}/bin/waydroid show-full-ui"
...
```
after it finished setting up it goes to a black screen.

When I ssh into the device and check the logs they are filled with this:
```
hostname kernel: binder_debug: 8 callbacks suppressed
hostname kernel: binder: 817:817 cannot find target node
hostname kernel: binder: 817:817 transaction call to 0:0 failed 905/29189/-22, size 0-0 line 3030
hostname kernel: binder: 1166:1166 cannot find target node
hostname kernel: binder: 817:817 cannot find target node
hostname kernel: binder: 817:817 transaction call to 0:0 failed 907/29189/-22, size 0-0 line 3030
hostname kernel: binder: 1166:1166 transaction call to 0:0 failed 908/29189/-22, size 0-0 line 3030
hostname kernel: binder: 1166:1166 cannot find target node
hostname kernel: binder: 817:817 cannot find target node
hostname kernel: binder: 817:817 transaction call to 0:0 failed 910/29189/-22, size 0-0 line 3030
hostname kernel: binder: 1166:1166 transaction call to 0:0 failed 909/29189/-22, size 0-0 line 3030

```
### Expected behavior
waydroid container starts up properly and is launched into the full ui with cage

### Additional context
in the notes user "alice" is a normal user

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-linux"`
 - host os: `Linux 6.0.12, NixOS, 23.11 (Tapir), 23.11pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/255048
