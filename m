From: "treed" <treed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: barman cron tries to run barman wrapper script with python
Date: Sun, 22 Aug 2021 09:25:10 +0000
Message-ID: <135238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135238
X-GitHub-Login: treed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The `barman cron` command is supposed to run minutely to launch various barman-related commands. However, it is hard-coded to prepend the command with a python interpreter. It *is* getting a real python interpreter, but the `barman` which is in the path is not Python, but a shell wrapper script.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install barman
2. Add a cron for barman
3. Cron fails to run correctly

The cron config in question:
```nix
    services.cron = {
      enable = true;
      systemCronJobs = [
        "* * * * * barman ${pkgs.systemd}/bin/systemd-cat -t barman-cron ${pkgs.barman}/bin/barman -c /etc/barman.conf -q cron --keep-descriptors"
      ];
    };
```
### Expected behavior

`barman cron` is able to execute its various subprocesses

### Screenshots

Aug 22 02:21:07 neta barman-cron[2578]: SyntaxError: invalid syntax
Aug 22 02:21:07 neta barman-cron[2577]:   File "/nix/store/a731yhifww58ixxbafrgkmraal1wcv0f-barman-2.12/bin/barman", line 2
Aug 22 02:21:07 neta barman-cron[2577]:     export PATH='/nix/store/4s0h5aawbap3xhldxhcijvl26751qrjr-python3-3.8.9/bin:/nix/store/a731yhifww58ixxbafrgkmraal1wcv0f-barman-2.12/bin:/nix/store/22l1yckhf52hyyjnz14b77zbcqffph8j-python3.8-jmespath-0.10.0/bin:/nix/store/74hn6s7fa8k0qf20hj9f9vm92j6r4npf-python3.8-docutils-0.16/bin:/nix/store/i3lcb8bsy3vailhmnn9lwa9kaw9f3fdg-python3.8-argcomplete-1.12.2/bin:/nix/store/8hw5xh692ihfdzrv64rj3afxkj2fsi5r-python3.8-chardet-4.0.0/bin'${PATH:+':'}$PATH

You can see the execve call from strace here:

[pid  2560] execve("/nix/store/4s0h5aawbap3xhldxhcijvl26751qrjr-python3-3.8.9/bin/python3.8", ["/nix/store/4s0h5aawbap3xhldxhcijvl26751qrjr-python3-3.8.9/bin/python3.8", "/nix/store/a731yhifww58ixxbafrgkmraal1wcv0f-barman-2.12/bin/barman", "-c", "/etc/barman.conf", "-q", "receive-wal", "zenithia"], 0x7ffcbd6fa408 /* 30 vars */ <unfinished ...>

### Notify maintainers

@freezeboy

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.43, NixOS, 21.05.961.1f91fd10406 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.12`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: barman
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/135238
