From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Couldn't initialize supplicant interface: GDBus.Error:fi.w1.wpa_supplicant1.UnknownError: wpa_supplicant couldn't grab this interface.
Date: Mon, 20 Mar 2023 12:24:11 +0000
Message-ID: <222181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222181
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
- NetworkManager and wpa_supplicant is *completely* busted on my system. NetworkManager fails to manage *any* interface with an error that goes:
```device (<interface name>) Couldn't initialize supplicant interface: GDBus.Error:fi.w1.wpa_supplicant1.UnknownError: wpa_supplicant couldn't grab this interface.```
- Additionally, despite `systemctl status wpa_supplicant` showing no errors, wpa_cli fails with `
Could not connect to wpa_supplicant: (nil) - re-trying`

### Steps To Reproduce
I'm not entirely sure if those steps below are reliable, as this behaviour is only present on my desktop computer (driver issue?)
Nevertheless, here are the steps to (re)produce the behavior:
1. use NetworkManager on nixos-unstable on latest commit
2. boot into session and run `systemctl status NetworkManager`
3. observe the logs
4. (optionally) run `systemctl status wpa_supplicant` followed by `wpa_cli`
5. The NetworkManager logs will look something like [this](https://p.frzn.dev/8zo).

### Expected behavior
NetworkManager should successfully pick up the desired interface and connect to the network.

### Additional context
There is a chance that this issue is *entirely* specific to [https://github.com/notashelf/dotfiles](my setup). However I am unable to consistently bisect my configuration due to bootloader changes and therefore pin the exact commit that broke networking.. I know for a fact that [this](https://github.com/NotAShelf/dotfiles/commit/6fee3a6c87dd3fdeae916e67c408ff71f7a984f9) is the last good commit, but again, I am unable to identify which flake bump or configuration change has broken networking for me. While I do have some kernel parameters to optimize tcp, disablnig those has changed nothing. I am hoping that someone has encountered and resolved a similar issue while reporting this issue.

P.S: On both last working and any bad commit, the following error is present:
```sh
dns-mgr: update-pending changed: DNS plugin did not become ready again. Assume something is wrong
```
### Notify maintainers

N/A

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.2.1, NixOS, 23.05 (Stoat), 23.05.20230228.68196a6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - nixpkgs: `/nix/store/lihi7wm1mshsjbr1asil43xw23mi10rs-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/222181
