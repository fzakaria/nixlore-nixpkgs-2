From: "nixinator" <nixinator@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sshd races binding to tailscale addresses.
Date: Sat, 19 Feb 2022 17:33:54 +0000
Message-ID: <160925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160925
X-GitHub-Login: nixinator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

between -        "rev": "0f316e4d72daed659233817ffe52bf08e081b5de", (21.11) works!
                        "rev": "2128d0aa28edef51fd8fef38b132ffc0155595df", problem!

A race condition has/may been introduced when binding sshd to tailscale ip addresses exclusively.

I presume that  this is to do with ordering of the services, or it could be a race that i had before but not noticed.

Before i close this , anyone else seeing this problem?


### Steps To Reproduce
Steps to reproduce the behavior:
1. ... upgrade to "2128d0aa28edef51fd8fef38b132ffc0155595df
2. ...nixos-rebuild switch

```
systemd[1]: sshd.service: Main process exited, code=exited, status=255/EXCEPTION
Feb 19 17:02:05 z620 sshd[1406]: fatal: Cannot bind any address.
Feb 19 17:02:05 z620 sshd[1406]: error: Bind to port 22 on 100.122.121.111 failed: Cannot assign requested address.
Feb 19 17:02:05 z620 sshd[1402]: fatal: Cannot bind any address.
```

i'll bisect it when i get a chance.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/160925
