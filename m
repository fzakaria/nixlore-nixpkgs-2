From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: "fhsUserEnv" does not work since last upgrade
Date: Thu, 27 May 2021 23:36:44 +0000
Message-ID: <124710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124710
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
`buildFhsUserEnv` has stopped working since the last time I upgraded nixos.

**To Reproduce**
```
let
  pkgs = import <nixpkgs> {};
  fhs = pkgs.buildFHSUserEnv {
    name = "fhs";
    runScript = "fhs";
  };
in
  pkgs.mkShell {
    buildInputs = [ fhs ];
  }
```
Invoking `nix-shell --run fhs` with this shell.nix will generate the following error:
```
$ nix-shell --run fhs
** Message: 04:57:28.266: Requires Linux version >= 3.19 built with CONFIG_USER_NS

** (process:28475): ERROR **: 04:57:28.268: main: unshare: No space left on device
```
**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.11.21, NixOS, 20.09.4192.b8f96258307 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210503_6d2553a`
 - channels(fctorial): `""`
 - channels(root): `"nixos-20.09.4192.b8f96258307"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/124710
