From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Discord fails to launch under firejail
Date: Tue, 04 Jan 2022 03:46:04 +0000
Message-ID: <153430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153430
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When run under firejail, Discord hangs for several seconds and then exits, without ever even opening a window.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Add the following item to `programs.firejail.wrappedBinaries` in the system Nix configuration.  (Do not include `discord` in `environment.systemPackages`.)
    ```nix
    discord = {
      executable = "${lib.getBin pkgs.discord}/bin/Discord";
      profile = "${pkgs.firejail}/etc/firejail/Discord.profile";
    };
    ```
2. Run `nixos-rebuild switch`
3. Ensure that Discord is not already running.
4. From the terminal, run `discord`, and observe the output:
```console
$ discord
Reading profile /nix/store/20yy0hv5r5gv0ynn4w3jdkv715ab01k1-firejail-0.9.66/etc/firejail/Discord.profile
Reading profile /nix/store/20yy0hv5r5gv0ynn4w3jdkv715ab01k1-firejail-0.9.66/etc/firejail/Discord.local
Reading profile /nix/store/20yy0hv5r5gv0ynn4w3jdkv715ab01k1-firejail-0.9.66/etc/firejail/globals.local
Reading profile /nix/store/20yy0hv5r5gv0ynn4w3jdkv715ab01k1-firejail-0.9.66/etc/firejail/discord-common.profile
Reading profile /nix/store/20yy0hv5r5gv0ynn4w3jdkv715ab01k1-firejail-0.9.66/etc/firejail/discord-common.local
Reading profile /nix/store/20yy0hv5r5gv0ynn4w3jdkv715ab01k1-firejail-0.9.66/etc/firejail/electron.profile
Reading profile /nix/store/20yy0hv5r5gv0ynn4w3jdkv715ab01k1-firejail-0.9.66/etc/firejail/electron.local
Reading profile /nix/store/20yy0hv5r5gv0ynn4w3jdkv715ab01k1-firejail-0.9.66/etc/firejail/disable-common.inc
Reading profile /nix/store/20yy0hv5r5gv0ynn4w3jdkv715ab01k1-firejail-0.9.66/etc/firejail/disable-devel.inc
Reading profile /nix/store/20yy0hv5r5gv0ynn4w3jdkv715ab01k1-firejail-0.9.66/etc/firejail/disable-exec.inc
Reading profile /nix/store/20yy0hv5r5gv0ynn4w3jdkv715ab01k1-firejail-0.9.66/etc/firejail/disable-passwdmgr.inc
Reading profile /nix/store/20yy0hv5r5gv0ynn4w3jdkv715ab01k1-firejail-0.9.66/etc/firejail/disable-programs.inc
Reading profile /nix/store/20yy0hv5r5gv0ynn4w3jdkv715ab01k1-firejail-0.9.66/etc/firejail/whitelist-common.inc
Reading profile /nix/store/20yy0hv5r5gv0ynn4w3jdkv715ab01k1-firejail-0.9.66/etc/firejail/whitelist-var-common.inc
Warning: Warning: NVIDIA card detected, nogroups command disabled
Parent pid 3148384, child pid 3148385
Private /opt installed in 0.00 ms
1 program installed in 1.55 ms
Warning: skipping alternatives for private /etc
Warning: skipping ca-certificates for private /etc
Warning: skipping crypto-policies for private /etc
Warning: skipping ld.so.cache for private /etc
Warning: skipping password for private /etc
Private /etc installed in 5.39 ms
Private /usr/etc installed in 0.00 ms
Child process initialized in 47.62 ms
Fontconfig error: Cannot load default config file: No such file: (null)
Discord 0.0.16
Fontconfig error: Cannot load default config file: No such file: (null)
Cannot exec gzip.
sys_waitpid() for gzip process failed.

Unexpected crash report id length
Failed to get crash dump id.
Report Id:
Cannot exec gzip.
sys_waitpid() for gzip process failed.

Unexpected crash report id length
Failed to get crash dump id.
Report Id:

Parent is shutting down, bye...

$
```

### Expected behavior
I expected Discord to launch normally, even if some functionality was broken by the sandboxing.

### Additional context
I get the exact same behaviour if I have discord installed via `environment.systemPackages` instead of `programs.firejail.wrappedBinaries`, and invoke discord by running `firejail discord`, but it successfully launches if I add the `--noprofile` flag to `firejail`.

### Notify maintainers
firejail: @peterhoeg
discord: @ldesgoui @MP2E

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
$ nix-shell -p nix-info --run "nix-info -m"
$ nix-shell -p nix-info --run "nix-info -m"
these paths will be fetched (0.06 MiB download, 0.30 MiB unpacked):
  /nix/store/gd7ihraqqpginv5cmhgk347nfn2iiqkj-bash-interactive-5.1-p8-dev
copying path '/nix/store/gd7ihraqqpginv5cmhgk347nfn2iiqkj-bash-interactive-5.1-p8-dev' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.88, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"nixos-21.11.334984.08370e1e271"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/153430
