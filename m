From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: alacritty: startup fails with `Could not create EGL display object`
Date: Wed, 12 May 2021 03:05:38 +0000
Message-ID: <122671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122671
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Alacritty refuses to start:
```
> alacritty
Created log file at "/tmp/Alacritty-21045.log"
[2021-05-11 19:43:37.692188357] [ERROR] [alacritty] Alacritty encountered an unrecoverable error:
                                                    
                                                    	Error creating GL context; Received multiple errors. Errors: `[OsError("Could not create EGL display object"), OsError("`glXQueryExtensionsString` found no glX extensions")]`
```
**To Reproduce**
Steps to reproduce the behavior:
1. Install alacritty
2. Run alacritty

**Expected behavior**
Alacritty to operate normally.

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**
I'm running Ubuntu 20.04.2 LTS with nix installed.
```
> alacritty --version
alacritty 0.7.2
```
Doing a bit of snooping, https://github.com/NixOS/nixpkgs/issues/80702 seems related. However, their fix of just updating packages doesn't work for me.

**Notify maintainers**

@Br1ght0ne @mic92 @cole-h @ma27

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
> nix-shell -p nix-info --run "nix-info -m"
these paths will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/rcw3a87m7jycgr6hfbg6zrnr3fj6wg20-nix-info
copying path '/nix/store/rcw3a87m7jycgr6hfbg6zrnr3fj6wg20-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.0-73-generic, Ubuntu, 20.04.2 LTS (Focal Fossa)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(skainswo): `"home-manager, nixpkgs-21.05pre287374.1c16013bd6e"`
 - nixpkgs: `/home/skainswo/.nix-defexpr/channels/nixpkgs`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: alacritty
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/122671
