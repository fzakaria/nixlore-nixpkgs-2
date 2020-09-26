From: "lennartmueh" <lennartmueh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sshd: Unable to load host key, empty file
Date: Sat, 26 Sep 2020 10:00:14 +0000
Message-ID: <98842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98842
X-GitHub-Login: lennartmueh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
New, clean install of NixOS, `sshd` did not start automatically, because this bug. The host key files were empty. The bug was already [mentioned in Discourse](https://discourse.nixos.org/t/cant-start-ssh-daemon/8486/2).

Following command fixed the bug for me: `ssh-keygen -A`

The log:
```
sshd[781]: Unable to load host key "/etc/ssh/ssh_host_rsa_key": invalid format
sshd[781]: Unable to load host key "/etc/ssh/ssh_host_rsa_key": invalid format
sshd[781]: Unable to load host key: /etc/ssh/ssh_host_rsa_key
sshd[781]: Unable to load host key "/etc/ssh/ssh_host_ed25519_key": invalid format
sshd[781]: Unable to load host key: /etc/ssh/ssh_host_ed25519_key
sshd[781]: sshd: no hostkeys available -- exiting.
systemd[1]: sshd.service: Main process exited, code=exited, status=1/FAILURE
systemd[1]: sshd.service: Failed with result 'exit-code'.
```
My `ssh`-config:
```
  services.openssh.enable = true;
  services.openssh.ports = [ $port ];
  services.openssh.passwordAuthentication = false;
```
**To Reproduce**
Steps to reproduce the behavior:
1. Initial install
2. `sshd` did not start.

**Expected behavior**
`sshd` starts and host key files get generated.

**Notify maintainers**

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.67, NixOS, 20.03.3021.5659cb448e9 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels(root): `"nixos-20.03.3021.5659cb448e9"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module: sshd
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/98842
