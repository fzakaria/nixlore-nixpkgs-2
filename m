From: "rapenne-s" <rapenne-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-rebuild switch exit code shouldn't be 0 when /boot/ is lacking space
Date: Tue, 06 Sep 2022 07:58:21 +0000
Message-ID: <189966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189966
X-GitHub-Login: rapenne-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`nixos-rebuild switch` doesn't report an error in the case of a lack of disk space on /boot

This is slightly related to #23926

### Steps To Reproduce

fill `/boot` to reproduce the use case
```
[root@x1:/var/bento]# dd if=/dev/zero of=/boot/foobar bs=10M
```

`nixos-rebuild` is reporting an issue on `/boot` but the exit code is 0 while it failed to achieve its task.

```
[root@x1:/var/bento]# nixos-rebuild switch --flake .#bento-machine
warning: Git tree '/var/bento' is dirty
building the system configuration...
warning: Git tree '/var/bento' is dirty
ignoring default profile in the list of boot entries because of the following error:
[Errno 28] No space left on device
activating the configuration...
setting up /etc...
reloading user units for solene...
setting up tmpfiles

[root@x1:/var/bento]# echo $?
0
```

Clean `/boot/foobar` to restore your system
```
[root@x1:/var/bento]# rm /boot/foobar
```


### Expected behavior

`nixos-rebuild` exit code shouldn't be `0`


### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.19.2, NixOS, 22.11 (Raccoon), 22.11.20220901.2da64a8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/189966
