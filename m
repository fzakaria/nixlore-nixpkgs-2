From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Wire fails to launch under firejail
Date: Tue, 04 Jan 2022 03:56:47 +0000
Message-ID: <153433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153433
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When run under firejail, wire-desktop hangs for several seconds and then exits, without ever even opening a window.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Add the following item to `programs.firejail.wrappedBinaries` in the system Nix configuration.  (Do not include `discord` in `environment.systemPackages`.)
    ```nix
    wire-desktop = {
      executable = "${lib.getBin pkgs.wire-desktop}/bin/wire-desktop";
      profile = "${pkgs.firejail}/etc/firejail/wire-desktop.profile";
    };
    ```
2. Run `nixos-rebuild switch`
3. Ensure that Wire is not already running.
4. From the terminal, run `wire-desktop`, and observe the output:
```console
$ wire-desktop
Reading profile /nix/store/20yy0hv5r5gv0ynn4w3jdkv715ab01k1-firejail-0.9.66/etc/firejail/wire-desktop.profile
Reading profile /nix/store/20yy0hv5r5gv0ynn4w3jdkv715ab01k1-firejail-0.9.66/etc/firejail/wire-desktop.local
Reading profile /nix/store/20yy0hv5r5gv0ynn4w3jdkv715ab01k1-firejail-0.9.66/etc/firejail/globals.local
Reading profile /nix/store/20yy0hv5r5gv0ynn4w3jdkv715ab01k1-firejail-0.9.66/etc/firejail/electron.profile
Reading profile /nix/store/20yy0hv5r5gv0ynn4w3jdkv715ab01k1-firejail-0.9.66/etc/firejail/electron.local
Reading profile /nix/store/20yy0hv5r5gv0ynn4w3jdkv715ab01k1-firejail-0.9.66/etc/firejail/disable-common.inc
Reading profile /nix/store/20yy0hv5r5gv0ynn4w3jdkv715ab01k1-firejail-0.9.66/etc/firejail/disable-devel.inc
Reading profile /nix/store/20yy0hv5r5gv0ynn4w3jdkv715ab01k1-firejail-0.9.66/etc/firejail/disable-interpreters.inc
Reading profile /nix/store/20yy0hv5r5gv0ynn4w3jdkv715ab01k1-firejail-0.9.66/etc/firejail/disable-passwdmgr.inc
Reading profile /nix/store/20yy0hv5r5gv0ynn4w3jdkv715ab01k1-firejail-0.9.66/etc/firejail/disable-programs.inc
Reading profile /nix/store/20yy0hv5r5gv0ynn4w3jdkv715ab01k1-firejail-0.9.66/etc/firejail/whitelist-common.inc
Warning: Warning: NVIDIA card detected, nogroups command disabled
Parent pid 3212690, child pid 3212691
2 programs installed in 1.83 ms
Warning: skipping alternatives for private /etc
Warning: skipping ca-certificates for private /etc
Warning: skipping crypto-policies for private /etc
Private /etc installed in 2.87 ms
Private /usr/etc installed in 0.00 ms
Child process initialized in 39.50 ms
Fontconfig error: Cannot load default config file: No such file: (null)
Fontconfig error: Cannot load default config file: No such file: (null)

Parent is shutting down, bye...

$
```

### Expected behavior
I expected Wire to launch normally, even if some functionality was broken by the sandboxing.

### Additional context
I get the exact same behaviour if I have Wire installed via `environment.systemPackages` instead of `programs.firejail.wrappedBinaries`, and invoke discord by running `firejail wire-desktop`, even with the `--noprofile` `firejail` option.

### Notify maintainers
firejail: @peterhoeg
wire-desktop: @arianvp @kiwi @toonn

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.88, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"nixos-21.11.334984.08370e1e271"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/153433
