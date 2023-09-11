From: "spacebanana420" <spacebanana420@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Throttled daemon fails to start on boot
Date: Mon, 11 Sep 2023 12:34:30 +0000
Message-ID: <254553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/254553
X-GitHub-Login: spacebanana420
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
[Throttled](https://search.nixos.org/options?channel=unstable&show=services.throttled.enable&from=0&size=50&sort=relevance&type=packages&query=throttled) works if started manually, but the daemon is failing to start on boot (NixOS unstable).

### Steps To Reproduce
Steps to reproduce the behavior:
1. Add to your configuration.nix:
```nix
services.throttled.enable = true;
```
2. Change to unstable channel and run ```nixos-rebuild switch```
3. Reboot
4. Throttled's daemon should fail to initialize
5. Run systemctl status throttled.service and check the error info

### Expected behavior
Throttled's daemon should fail to initialize on boot with this error:
```console
[space@CirnOS:~]$ systemctl status throttled.service 
× throttled.service - Stop Intel throttling
     Loaded: loaded (/etc/systemd/system/throttled.service; enabled; preset: enabled)
    Drop-In: /nix/store/mpld67zwhiq4i6gdim71zjb7qwhdc64a-system-units/throttled.service.d
             └─overrides.conf
     Active: failed (Result: exit-code) since Mon 2023-09-11 10:16:06 WEST; 20s ago
   Duration: 241ms
    Process: 692 ExecStart=/nix/store/6y21vx7nskvzdfw3x3bkqwd33r1pf10j-throttled-0.10.0/bin/throttled.py>
   Main PID: 692 (code=exited, status=1/FAILURE)
         IP: 0B in, 0B out
        CPU: 85ms

set 11 10:16:06 CirnOS throttled.py[692]:     retcode = call(*popenargs, **kwargs)
set 11 10:16:06 CirnOS throttled.py[692]:   File "/nix/store/vagb0sjv83ybi435i6iiv10hjrdghph9-python3-3.>
set 11 10:16:06 CirnOS throttled.py[692]:     with Popen(*popenargs, **kwargs) as p:
set 11 10:16:06 CirnOS throttled.py[692]:   File "/nix/store/vagb0sjv83ybi435i6iiv10hjrdghph9-python3-3.>
set 11 10:16:06 CirnOS throttled.py[692]:     self._execute_child(args, executable, preexec_fn, close_fd>
set 11 10:16:06 CirnOS throttled.py[692]:   File "/nix/store/vagb0sjv83ybi435i6iiv10hjrdghph9-python3-3.>
set 11 10:16:06 CirnOS throttled.py[692]:     raise child_exception_type(errno_num, err_msg, err_filenam>
set 11 10:16:06 CirnOS throttled.py[692]: FileNotFoundError: [Errno 2] No such file or directory: 'modpr>
set 11 10:16:06 CirnOS systemd[1]: throttled.service: Main process exited, code=exited, status=1/FAILURE
set 11 10:16:06 CirnOS systemd[1]: throttled.service: Failed with result 'exit-code'.
```
### Notify maintainers

@michaelpj

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[space@CirnOS:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.1, NixOS, 23.11 (Tapir), 23.11pre523790.db9208ab987c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - channels(space): `"nixos"`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/254553
