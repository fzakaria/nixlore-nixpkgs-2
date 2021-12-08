From: "bernadinm" <bernadinm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ddclient.service no longer accepts configFile
Date: Wed, 08 Dec 2021 04:53:23 +0000
Message-ID: <149519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/149519
X-GitHub-Login: bernadinm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

It looks like a regression was introduced with this change here that no longer allows the `configFile` path to be considered.

### Steps To Reproduce
Steps to reproduce the behavior:
1. In your configuration.nix file, simply add the following below:
```
services.ddclient = { enable = true; configFile = "/home/user/configs/ddclient/ddclient.conf"; }; # dynamicdns
```
This apparently is introduced from PR #148417.

### Expected behavior
The ddclient.service systems unit should pick up the file specified on the `configFile` but it now defaults to `/run/ddclient/ddclient.conf`

### Screenshots
If applicable, add screenshots to help explain your problem.
```console
× ddclient.service - Dynamic DNS Client
     Loaded: loaded (/etc/systemd/system/ddclient.service; enabled; vendor preset: enabled)
     Active: failed (Result: exit-code) since Tue 2021-12-07 20:41:47 PST; 29ms ago
TriggeredBy: ● ddclient.timer
    Process: 748995 ExecStartPre=/nix/store/<store>-ddclient-prestart (code=exited, status=0/SUCCESS)
    Process: 748997 ExecStart=/nix/store/<store>-perl5.34.0-ddclient-3.9.1/bin/ddclient -file /run/ddclient/ddclient.conf (code=exited, status=1/FAILURE)
   Main PID: 748997 (code=exited, status=1/FAILURE)
         IP: 0B in, 0B out
        CPU: 73ms
```
### Additional context
I simply did the following command to have this fail:
```
nixos-rebuild switch --upgrade
```
### Notify maintainers

@felschr @symphorien @bjornfor

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
this path will be fetched (0.06 MiB download, 0.30 MiB unpacked):
  /nix/store/4i653qmy6rs7r3m6zh60j0nwnnc5gi6k-bash-interactive-5.1-p12-dev
copying path '/nix/store/4i653qmy6rs7r3m6zh60j0nwnnc5gi6k-bash-interactive-5.1-p12-dev' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.79, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4`
 - channels(miguel): `"nixos-21.11pre331460.931ab058daa"`
 - channels(root): `"nixos-22.05pre336298.bc5d68306b4, nixos-unstable-21.11pre331460.931ab058daa"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/149519
