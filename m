From: "feijoas" <feijoas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `systemctl suspend` suddenly requires root
Date: Mon, 10 Jan 2022 05:53:53 +0000
Message-ID: <154252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154252
X-GitHub-Login: feijoas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
After the last upgrade I am no longer able to suspend from gnome. The computer suspends for a few seconds, then resumes.
```console
journalctl | grep -C 10 systemd-sleep | tail -n 20                   
Jan 08 15:23:42 yoga kernel: R13: 00007f06f00013d0 R14: 00007f0714019990 R15: 00007f06f0006ed0
Jan 08 15:23:42 yoga kernel:  </TASK>
Jan 08 15:23:42 yoga kernel: 
Jan 08 15:23:42 yoga kernel: OOM killer enabled.
Jan 08 15:23:42 yoga rtkit-daemon[3030]: The canary thread is apparently starving. Taking action.
Jan 08 15:23:42 yoga rtkit-daemon[3030]: Demoting known real-time threads.
Jan 08 15:23:42 yoga rtkit-daemon[3030]: Demoted 0 threads.
Jan 08 15:23:42 yoga kernel: Restarting tasks ... done.
Jan 08 15:23:42 yoga bluetoothd[1531]: Controller resume with wake event 0x0
Jan 08 15:23:42 yoga systemd-sleep[221134]: Failed to put system to sleep. System resumed again: Device or resource busy
Jan 08 15:23:42 yoga kernel: PM: suspend exit
Jan 08 15:23:42 yoga systemd[1]: systemd-suspend.service: Main process exited, code=exited, status=1/FAILURE
Jan 08 15:23:42 yoga systemd[1]: systemd-suspend.service: Failed with result 'exit-code'.
Jan 08 15:23:42 yoga systemd[1]: Failed to start System Suspend.
Jan 08 15:23:42 yoga systemd[1]: Dependency failed for Suspend.
Jan 08 15:23:42 yoga systemd[1]: suspend.target: Job suspend.target/start failed with result 'dependency'.
Jan 08 15:23:42 yoga systemd[1]: systemd-suspend.service: Consumed 3.004s CPU time, no IP traffic.
Jan 08 15:23:42 yoga systemd[1]: Stopped target Sleep.
Jan 08 15:23:42 yoga systemd[1]: Starting Post-Resume Actions...
Jan 08 15:23:42 yoga systemd-logind[1673]: Operation 'sleep' finished.
```
However, `sudo systemctl suspend` works as expected.

I have  `boot.kernelParams = [ "mem_sleep_default=deep" ];` in my configuration.

### Steps To Reproduce
Steps to reproduce the behavior:
1. close lid on laptop or use "suspend" from menu or use `systemctl suspend`

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.12, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.6.0pre20211217_6e6e998`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
```console
cat flake.lock
{
  "nodes": {
    "home-manager": {
      "inputs": {
        "nixpkgs": [
          "nixpkgs"
        ]
      },
      "locked": {
        "lastModified": 1641459437,
        "narHash": "sha256-z0IOcc6LLbVhyri/aTyWzRqJs3p1pBK9idOiMwCWiqs=",
        "owner": "nix-community",
        "repo": "home-manager",
        "rev": "c751aeb19e84a0a777f36fd5ea73482a066bb406",
        "type": "github"
      },
      "original": {
        "owner": "nix-community",
        "repo": "home-manager",
        "type": "github"
      }
    },
    "nixpkgs": {
      "locked": {
        "lastModified": 1641463613,
        "narHash": "sha256-xZN9igqdZvnhSeTx8OlGby/OaYQHwgXVrBrPW0gLEh8=",
        "owner": "nixos",
        "repo": "nixpkgs",
        "rev": "77fda7f672726e1a95c8cd200f27bccfc86c870b",
        "type": "github"
      },
      "original": {
        "owner": "nixos",
        "ref": "nixpkgs-unstable",
        "repo": "nixpkgs",
        "type": "github"
      }
    },
    "root": {
      "inputs": {
        "home-manager": "home-manager",
        "nixpkgs": "nixpkgs"
      }
    }
  },
  "root": "root",
  "version": 7
}

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/154252
