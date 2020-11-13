From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nextcloud-client 3.0.3 crashes
Date: Fri, 13 Nov 2020 10:23:34 +0000
Message-ID: <103680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103680
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Since I last updated, the Nextcloud client consistently crashes. I've installed it via home-manager.

**To Reproduce**
Steps to reproduce the behavior:

```
$ systemctl --user restart nextcloud-client.service 

$ systemctl --user status nextcloud-client.service 
● nextcloud-client.service - Nextcloud Client
     Loaded: loaded (/nix/store/pnlqj1ax06nqj62pw6awjq3kf58r205b-home-manager-files/.config/systemd/user/nextcloud-client.service; enabled; vendor preset: enabled)
     Active: failed (Result: signal) since Fri 2020-11-13 11:20:26 CET; 1s ago
    Process: 5329 ExecStart=/nix/store/4zp0f109q5z515nfah3nskkfk901i8rn-nextcloud-client-3.0.3/bin/nextcloud (code=killed, signal=SEGV)
   Main PID: 5329 (code=killed, signal=SEGV)

Nov 13 11:20:24 nixos systemd[2107]: Started Nextcloud Client.
Nov 13 11:20:26 nixos systemd[2107]: nextcloud-client.service: Main process exited, code=killed, status=11/SEGV
Nov 13 11:20:26 nixos systemd[2107]: nextcloud-client.service: Failed with result 'signal'.
Nov 13 11:20:26 nixos systemd-coredump[5342]: Process 5329 (.nextcloud-wrap) of user 1000 dumped core.
```

**Notify maintainers**

@caugner 

**Metadata**

 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.70, NixOS, 21.03pre246543.24c9b05ac53 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(root): `"musnix, nixos-21.03pre251123.b839d4a8557, nixos-hardware"`
 - channels(turion): `"home-manager, nixpkgs-21.03pre251123.b839d4a8557, nixos-19.03-19.03.173691.34c7eb7545d"`
 - nixpkgs: `/home/turion/.nix-defexpr/channels/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
nextcloud-client
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/103680
