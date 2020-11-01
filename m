From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ordering cycle for nix-daemon.socket/start job
Date: Sun, 01 Nov 2020 18:21:43 +0000
Message-ID: <102372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102372
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Seldomly, Nix will not be able to communicate with the daemon via the socket. The following can be found in the journal:
```
Oct 30 13:04:49 bismuth systemd[1]: sockets.target: Found ordering cycle on nix-daemon.socket/start
Oct 30 13:04:49 bismuth systemd[1]: sockets.target: Job nix-daemon.socket/start deleted to break ordering cycle starting with sockets.target/start
```

**To Reproduce**
Steps to reproduce the behavior:
Unclear. 

**Expected behavior**
A clear and concise description of what you expected to happen.

**Notes**
Has symptoms equal to but seems to have a different cause than #87818.

**Metadata**
```
- system: `"x86_64-linux"`
 - host os: `Linux 5.8.13, NixOS, 20.09pre-git (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - nixpkgs: `/cfg/patched`
```
nixpkgs rev was 0b8799ecaaf0dc6b4c11583a3c96ca5b40fcfdfb with patches.

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
- services/misc/nix-daemon.nix
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/102372
