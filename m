From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sshuttle doesn't find `netstat`
Date: Tue, 05 Sep 2023 09:49:15 +0000
Message-ID: <253398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253398
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
sshuttle doesn't find netstat which seems to break its correct operation.

I am trying to use sshuttle just for some specific domains with `sshuttle @sshuttle.conf` and the following `sshuttle.conf` :
```
-r 
MY_RELAY.com
--disable-ipv6 
-N
--seed-hosts
host1.com,host2.com
--auto-hosts
-v
```

This doesn't work and I am not sure it is because of it but the logs show
`. HH: ['netstat', '-n'] failed: FileNotFoundError(2, 'No such file or directory')`
which is strange because `cat $(readlink -f $(which sshuttle))` shows that nettools (which contains netstat) is part of the wrapper (as requested on linux https://github.com/NixOS/nixpkgs/blob/bc901a14315f03cb02d5be6d7e4c8075cd0fe36c/pkgs/tools/security/sshuttle/default.nix#L48).

Looking at the start of the logs I see:
```
c : Starting firewall manager with command: ['/run/wrappers/bin/sudo', '-p', '[local sudo] Password: ', '/usr/bin/env', 'PYTHONPATH=/nix/store/p69jvvbd4vbhabcfi7546yf4gkqxh9ap-sshuttle-1.1.1/lib/python3.10/site-packages', '/nix/store/p69jvvbd4vbhabcfi7546yf4gkqxh9ap-sshuttle-1.1.1/bin/.sshuttle-wrapped', '-v', '--method', 'auto', '--firewall']
```
so it doesn't launch the `sshuttle` wrapper but another wrapper /nix/store/p69jvvbd4vbhabcfi7546yf4gkqxh9ap-sshuttle-1.1.1/bin/.sshuttle-wrapped which doesn't contain the added PATH towards netstat.

Note that sshuttle does some smartass changes to env and path:
https://github.com/sshuttle/sshuttle/blob/399d389af6f2fa099356c4703524878f73c39380/sshuttle/helpers.py#L160


### Expected behavior
I expect sshuttle to find netstat.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
sshuttle currently tunnels all my traffic but I would like to use it only for some domains

### Notify maintainers

@domenkozar @carlosdagos 

### Metadata

current nixos-unstable

---
GitHub: https://github.com/NixOS/nixpkgs/issues/253398
