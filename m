From: "mdekstrand" <mdekstrand@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cross-compiled git uses wrong bash
Date: Sat, 26 Dec 2020 16:34:24 +0000
Message-ID: <107639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107639
X-GitHub-Login: mdekstrand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The Bash scripts in a cross-compiled Git use the build host's Bash in their shebang lines instead of the target host.

**To Reproduce**
Steps to reproduce the behavior:
1. Build git in a cross-compiling environment (e.g. for Raspberry Pi 0):
 
       nixpkgs = {
        crossSystem = {
          system = "armv6l-linux";
          platform = lib.systems.platforms.raspberrypi;
        };

        localSystem = {
          system = "x86_64-linux";
        };

2. Inspect `git-submodule` in the resulting built package - it references native host bash
3. Try to run `git submodule` in the resulting git installed on the target host - results in the following error:

        fatal: cannot exec 'git-submodule': Exec format error

**Expected behavior**
`git submodule` correctly runs

**Notify maintainers**
@primeos @peti @wmertens @globin

**Metadata**

On the build host:

```
these paths will be fetched (0.05 MiB download, 0.28 MiB unpacked):
  /nix/store/ajidkqg53y0zvh0m5cjgqiw3pf9cvlf0-bash-interactive-4.4-p23-dev
copying path '/nix/store/ajidkqg53y0zvh0m5cjgqiw3pf9cvlf0-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.84, NixOS, 20.09.2344.a3a3dda3bac (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.9`
 - channels(michael): `""`
 - channels(root): `"nixos-20.09.2344.a3a3dda3bac"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/107639
