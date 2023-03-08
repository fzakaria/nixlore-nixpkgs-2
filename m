From: "Zahrun" <Zahrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `plasmashell -v` segfaults
Date: Wed, 08 Mar 2023 16:01:43 +0000
Message-ID: <220168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220168
X-GitHub-Login: Zahrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The command `plasmashell -v` results in a segfault.
This seems to be the cause for https://github.com/NixOS/nixpkgs/issues/212828

I reproduced this segfault with official NixOS virtualbox ova from https://nixos.org/download.html#nixos-virtualbox (22.11.2939.96e18717904) both with default 22.11 and also after updating the whole system to unstable.

So far, I was able to get this in gdb:
```
Reading symbols from /nix/store/1jrbzvqikgyq906gs6p2cd1f2k3ad2xb-plasma-workspace-5.26.4.1/bin/.plasmashell-wrapped...
(No debugging symbols found in /nix/store/1jrbzvqikgyq906gs6p2cd1f2k3ad2xb-plasma-workspace-5.26.4.1/bin/.plasmashell-wrapped)
(gdb) set args -v
(gdb) run
Starting program: /nix/store/1jrbzvqikgyq906gs6p2cd1f2k3ad2xb-plasma-workspace-5.26.4.1/bin/.plasmashell-wrapped -v
[Thread debugging using libthread_db enabled]
Using host libthread_db library "/nix/store/2j8jqmnd9l7plihhf713yf291c9vyqjm-glibc-2.35-224/lib/libthread_db.so.1".
[New Thread 0x7ffff076c640 (LWP 274410)]
[New Thread 0x7fffeff6b640 (LWP 274411)]
[New Thread 0x7fffed619640 (LWP 274412)]
[New Thread 0x7fffece18640 (LWP 274413)]
[New Thread 0x7fffd8db1640 (LWP 274414)]
[New Thread 0x7fffd3fff640 (LWP 274415)]
[New Thread 0x7fffd37fe640 (LWP 274416)]
[New Thread 0x7fffd2ffd640 (LWP 274417)]
[New Thread 0x7fffd27fc640 (LWP 274418)]
[New Thread 0x7fffd1ffb640 (LWP 274419)]
[New Thread 0x7fffd17fa640 (LWP 274420)]
[New Thread 0x7fffd0ff9640 (LWP 274421)]
[New Thread 0x7fffaffff640 (LWP 274422)]
[Thread 0x7fffaffff640 (LWP 274422) exited]
[New Thread 0x7fffaffff640 (LWP 274423)]
plasmashell 5.26.4
[Thread 0x7fffaffff640 (LWP 274423) exited]
[Thread 0x7fffd8db1640 (LWP 274414) exited]
[Thread 0x7fffd0ff9640 (LWP 274421) exited]
[Thread 0x7fffd17fa640 (LWP 274420) exited]
[Thread 0x7fffd1ffb640 (LWP 274419) exited]
[Thread 0x7fffd27fc640 (LWP 274418) exited]
[Thread 0x7fffd2ffd640 (LWP 274417) exited]
[Thread 0x7fffd37fe640 (LWP 274416) exited]
[Thread 0x7fffd3fff640 (LWP 274415) exited]
[Thread 0x7fffece18640 (LWP 274413) exited]
[Thread 0x7fffed619640 (LWP 274412) exited]

Thread 2 "QDBusConnection" received signal SIGSEGV, Segmentation fault.
[Switching to Thread 0x7ffff076c640 (LWP 274410)]
0x00007ffff53bdc6c in QObject::disconnect(QObject const*, char const*, QObject const*, char const*) () from /nix/store/lrag8bdlffk1im9kj60b3xc6ivlhkm8q-qtbase-5.15.7/lib/libQt5Core.so.5
(gdb) bt
#0  0x00007ffff53bdc6c in QObject::disconnect(QObject const*, char const*, QObject const*, char const*) ()
   from /nix/store/lrag8bdlffk1im9kj60b3xc6ivlhkm8q-qtbase-5.15.7/lib/libQt5Core.so.5
#1  0x00007ffff5d14608 in ?? ()
   from /nix/store/lrag8bdlffk1im9kj60b3xc6ivlhkm8q-qtbase-5.15.7/lib/libQt5DBus.so.5
#2  0x00007ffff5d06568 in ?? ()
   from /nix/store/lrag8bdlffk1im9kj60b3xc6ivlhkm8q-qtbase-5.15.7/lib/libQt5DBus.so.5
#3  0x00007ffff5199e41 in ?? ()
   from /nix/store/lrag8bdlffk1im9kj60b3xc6ivlhkm8q-qtbase-5.15.7/lib/libQt5Core.so.5
#4  0x00007ffff4c33e86 in start_thread (arg=<optimized out>) at pthread_create.c:442
#5  0x00007ffff4cbad70 in clone3 () at ../sysdeps/unix/sysv/linux/x86_64/clone3.S:81
(gdb)
```
In my config I have
```
nixpkgs.config.packageOverrides = pkgs: {
    plasma-workspace = pkgs.plasma-workspace.overrideAttrs (oldAttrs: {
      separateDebugInfo = true;
    });
  };
```
But still don't get the debugging symbols. Any idea how to get them?

### Steps To Reproduce
Steps to reproduce the behavior:
1. `plasmashell -v`

### Expected behavior
No segfault

### Notify maintainers

@ttuegel @nyanloutre

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.97, NixOS, 22.11 (Raccoon), 22.11.2979.47c00341629`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(aroun): `""`
 - channels(root): `"nixos-22.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
EDIT: turns out the derivation to install for debugging symbols is `plasma-workspace.debug`. That does not really help, actually. I need the symbols for qtbase.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/220168
