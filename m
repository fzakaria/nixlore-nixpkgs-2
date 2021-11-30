From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: github-runner fails to restart after reboot
Date: Tue, 30 Nov 2021 15:04:28 +0000
Message-ID: <148024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148024
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
After rebooting the machine, the `github-runner.service` systemd service fails to start due to an "invalid user: ‘github-runner’"

### Steps To Reproduce
Steps to reproduce the behavior:
1. Reboot


### Expected behavior
The `github-runner.service` systemd service enters the `active (running)` state

### Screenshots
`journalctl -u github-runner.service`:  
```
-- Boot 43ff3711b71649398efdeeb0ecf55dfa --
Nov 29 20:18:21 build-worker-01 systemd[1]: Starting GitHub Actions runner...
Nov 29 20:18:21 build-worker-01 z9k737rfg50ng5618a08kx10jc5np0f5-github-runner-own-config-tokens.sh[1697]: chown: invalid user: ‘github-runner’
Nov 29 20:18:21 build-worker-01 systemd[1]: github-runner.service: Control process exited, code=exited, status=1/FAILURE
Nov 29 20:18:21 build-worker-01 systemd[1]: github-runner.service: Failed with result 'exit-code'.
Nov 29 20:18:21 build-worker-01 systemd[1]: Failed to start GitHub Actions runner.
```

### Additional context
It does not happen after every reboot. I have not found the circumstances that make the systemd service fail.

One workaround to bring the service back to the running state is to manually restart `github-runner.service`.

### Notify maintainers
@veehaitch @newam

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.4, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4`
 - nixpkgs: `/etc/src/nixpkgs`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: github-runner
# a list of nixos modules affected by the problem
module: github-runner
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/148024
