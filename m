From: "hexchen" <hexchen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NSD DNSSec broken after BIND 9.18.0
Date: Wed, 20 Apr 2022 13:40:27 +0000
Message-ID: <169442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169442
X-GitHub-Login: hexchen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
BIND 9.18.0 removed the python-based dnssec-keymgr, leading to failures in the nsd-dnssec unit.
```
Apr 20 12:41:12 koryaksky nsd-dnssec-start[4182876]: /nix/store/0rm8aws5rfxj4crab61yzffqldvc6xg2-unit-script-nsd-dnssec-start/bin/nsd-dnssec-start: line 7: /nix/store/57knpqw2siwi6saz3vws91hq33pvsg51-bind-9.18.1/bin/dnssec-keymgr: No such 
file or directory
```
### Steps To Reproduce
Enable dnssec handling via `services.nsd.zones.<name>.dnssec`

### Expected behavior
dnssec is properly handled

### Additional context
The deprecation of the dnssec-keymgr tool is documented here: https://downloads.isc.org/isc/bind9/9.18.2/doc/arm/html/notes.html#removed-features

Potential fix: package up https://gitlab.isc.org/isc-projects/dnssec-keymgr and use it instead of the no-longer included tools.

### Notify maintainers
@hrdinka

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.34, NixOS, 22.05 (Quokka), 22.05pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.7.0`
 - nixpkgs: `/etc/src/nixpkgs`
```
current nixpkgs hash: 1ffba9f2f683063c2b14c9f4d12c55ad5f4ed887

---
GitHub: https://github.com/NixOS/nixpkgs/issues/169442
