From: "emberdart" <emberdart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Acme kills system build if it needs to renew certs and then refuses to renew with onlySSL option.
Date: Tue, 07 Feb 2023 13:10:38 +0000
Message-ID: <215124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215124
X-GitHub-Login: emberdart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Acme will not renew vhosts with few or no days left to do so. The acme configs on the nginx services have:
```
onlySSL = true;
enableACME = true;
```
in the system's configuration.nix. Then this gives for day 0:

```console
× acme-dev.jolharg.com.service - Renew ACME certificate for dev.jolharg.com
     Loaded: loaded (/etc/systemd/system/acme-dev.jolharg.com.service; enabled; preset: enabled)
     Active: failed (Result: exit-code) since Tue 2023-02-07 12:54:59 GMT; 7s ago
TriggeredBy: ● acme-dev.jolharg.com.timer
    Process: 362576 ExecStart=/nix/store/pl0yn1aj4abd9bndzslz8sli2iymcjbn-unit-script-acme-dev.jolharg.com-start/bin/acme-dev.jolharg.com-start (code=exited, status=11)
   Main PID: 362576 (code=exited, status=11)
         IP: 14.8K in, 6.8K out
        CPU: 308ms

Feb 07 12:54:59 sinistra acme-dev.jolharg.com-start[362877]: ++ date +%s
Feb 07 12:54:59 sinistra acme-dev.jolharg.com-start[362576]: + now=1675774499
Feb 07 12:54:59 sinistra acme-dev.jolharg.com-start[362576]: + expiration_s=-8564
Feb 07 12:54:59 sinistra acme-dev.jolharg.com-start[362576]: + expiration_days=0
Feb 07 12:54:59 sinistra acme-dev.jolharg.com-start[362576]: + [[ 0 -gt 30 ]]
Feb 07 12:54:59 sinistra acme-dev.jolharg.com-start[362576]: + exit 11
Feb 07 12:54:59 sinistra systemd[1]: acme-dev.jolharg.com.service: Main process exited, code=exited, status=11/n/a
Feb 07 12:54:59 sinistra systemd[1]: acme-dev.jolharg.com.service: Failed with result 'exit-code'.
Feb 07 12:54:59 sinistra systemd[1]: Failed to start Renew ACME certificate for dev.jolharg.com
```

and `exit 1` for days 30 - 1. This shouldn't be breaking the rest of the build.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Rebuild system

### Expected behavior
Acme to renew properly and continue with system build.

### Notify maintainers
Unsure if it's the developers or the acme people atm.

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.9, NixOS, 23.05 (Stoat), 23.05pre451903.5a350a8f31b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.2`
 - channels(root): `"nixos, unstable"`
 - channels(dwd): `"nixos, unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
 ```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/215124
