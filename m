From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [20.09] nixos/acme regression: chown: Operation not permitted
Date: Thu, 11 Mar 2021 18:56:49 +0000
Message-ID: <115976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115976
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
An recent change on release-20.09 broke acme on my system:
```
acme-bforsman.name-start[22707]: + mkdir -p /var/www/challenges//.well-known/acme-challenge
acme-bforsman.name-start[22707]: + chown acme:acme /var/www/challenges//.well-known /var/www/challenges//.well-known/acme-challenge
acme-bforsman.name-start[22710]: chown: changing ownership of '/var/www/challenges//.well-known': Operation not permitted
systemd[1]: acme-bforsman.name.service: Main process exited, code=exited, status=1/FAILURE
```
It's trying to chown a path that's currently owned by root:
```
$ ls -ld /var/www/challenges/.well-known
drwxr-xr-x 3 root root 4096 May 28  2019 /var/www/challenges/.well-known
```
I track nixpkgs versions in my setup, so the working state is 2394284537b89471c87065b040d3dedd8b5907fe and the broken state is 8d82c865b416354a43cb30bd1945c3bbda27850d.

**To Reproduce**
(Not sure if this is easily reproducible, but...)

Have a config like
```
  security.acme.certs = {
    "${domainName}" = {
      email = adminEmailAddr;
      webroot = "/var/www/challenges/";
      extraDomainNames = [ /* redacted */ ];
    };
  };
```
and do an upgrade from NixOS 20.09 @ git commit 2394284537b89471c87065b040d3dedd8b5907fe to 8d82c865b416354a43cb30bd1945c3bbda27850d.

**Expected behavior**
That services that used to work don't get permission error and fail on the stable branch.

**Additional context**
I rolled back to the known good version, that failed now(!), I rolled forward again and manually fixed up the permissions. Now I'm getting this error:
```
Could not create client: get directory at 'https://acme-v02.api.letsencrypt.org/directory': Get "https://acme-v02.api.letsencrypt.org/directory": dial tcp: lookup acme-v02.api.letsencrypt.org: device or resource busy
```
And later: I manually restarted the acme service. Now everything seems fine.

**Notify maintainers**

CC @NixOS/acme
CC @m1cr0man due to their acme commits on release-20.09.

**Metadata**
```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.100, NixOS, 20.09.git.2394284 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - nixpkgs: `/etc/current-nixpkgs`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
  - nixos/modules/security/acme.nix
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/115976
