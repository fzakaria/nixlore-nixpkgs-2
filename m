From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libvirt dnsmasq conflicts with normal dnsmasq
Date: Wed, 19 Apr 2023 14:45:02 +0000
Message-ID: <227070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227070
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
If dnsmasq from libvirt launches before system dnsmasq (services.dnsmasq), the latter fails to start

### Steps To Reproduce
Steps to reproduce the behavior:
1. Enable libvirt
2. Enable dnsmasq
3. Wake up libvirt (will launch libvirt dnsmasq)
4. `systemctl start dnsmasq`
5. `sudo kill -9 $(pkill dnsmask) && sudo systemctl start dnsmasq` "solves" the problem

### Expected behavior
Both starting together without issues

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
```
abr 19 11:30:36 riverwood dnsmasq[2955566]: FAILED to start up
abr 19 11:30:36 riverwood dnsmasq[2955566]: failed to create listening socket for port 53: Address already in use
```
### Notify maintainers

@fpletz @globin @lovesegfault @edolstra

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
lucasew@riverwood ~/.dotfiles 0$ nix-shell -p nix-info --run 'nix-info -m'
Shell setup complete!
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.21, NixOS, 23.05 (Stoat), 23.05pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - nixpkgs: `/nix/store/6m1i0fw9z33yaxj67l5rmpz7y6n9yyds-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/227070
