From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [22.05] github-runner is outdated
Date: Tue, 08 Nov 2022 19:53:19 +0000
Message-ID: <200247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/200247
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
github-runner 2.296.2 is outdated and isn't supported by github anymore.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Enable `services.github-runner`
2. Register the runner with GitHub

### Expected behavior
The registered runner appears as "online" on GIthub

### Screenshots
```
$ journalctl -eu github-runner.service
[...]
Nov 08 19:44:47 build-worker-01 runsvc.sh[4610]: Starting Runner listener with startup type: service
Nov 08 19:44:47 build-worker-01 runsvc.sh[4610]: Started listener process, pid: 5111
Nov 08 19:44:48 build-worker-01 runsvc.sh[4610]: √ Connected to GitHub
Nov 08 19:44:48 build-worker-01 runsvc.sh[4610]: Current runner version: '2.296.2'
Nov 08 19:44:48 build-worker-01 runsvc.sh[4610]: 2022-11-08 19:44:48Z: Listening for Jobs
Nov 08 19:44:49 build-worker-01 runsvc.sh[4610]: An error occurred: Runner version v2.296.2 is deprecated and cannot receive messages.
Nov 08 19:44:49 build-worker-01 runsvc.sh[4610]: Runner listener exited with error code 2
Nov 08 19:44:49 build-worker-01 runsvc.sh[4610]: Runner listener exit with retryable error, re-launch runner in 5 seconds.
[...]
```

### Notify maintainers
@veehaitch @newam @kfollesdal @aanderse

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.0.7, NixOS, 22.05 (Quokka), 22.05pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - nixpkgs: `/etc/src/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/200247
