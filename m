From: "winny-" <winny-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: build-fhs-userenv-bubblewrap: handle roaming CIFS filesystems mounted in a root subdir
Date: Wed, 31 Aug 2022 19:04:25 +0000
Message-ID: <189160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189160
X-GitHub-Login: winny-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I have a roaming CIFS filesystem mounted at `/multimedia`.  This means when the server is available, systemd happily ensures access.  Otherwise I get an error such as: "no such device".  This is intentional.

When using programs that use `build-fhs-userenv-bubblewrap`, it appears all directories directly under `/` are bind-mounted, unless blacklisted.  This appears to cause a problem because bindmounting a roaming filesystems results in the following error:
```
$ sudo mount -o bind /multimedia /tmp/m
mount: /tmp/m: unknown filesystem type 'none'.
```
For example, when launching android-studio when the `/multimedia` mountpoint is not connected, I get the following error after a timeout:
```
bwrap: Can't bind mount /oldroot/multimedia on /newroot/multimedia: Unable to mount source on destination: No such device
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Install a program that uses `build-fhs-userenv-bubblewrap`
2. Set up a roaming filesystem (one that works with "netsplits") that mounts to a directory in `/`.  See https://nixos.wiki/wiki/Samba#cifs_mount
3. Try to run your program (e.g. `android-studio`)

### Expected behavior
program launches, bwrap is set up with usable parameters.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
My particular filesystem configuration https://gitlab.com/winny/nixos-configs/-/blob/9186c639498073cbb03ad8a82b1bf77d63ea4e28/common/base.nix

Work around, move the filesytem mountpoint to a directory whose parent is not `/`.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.52, NixOS, 22.05 (Quokka), 22.05.2720.058de381857`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"nixos-22.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`


```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/189160
