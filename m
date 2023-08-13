From: "L3Nya" <L3Nya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/zoneminder: using default storageDir doesn't work after switching to lib.optional
Date: Sun, 13 Aug 2023 18:37:55 +0000
Message-ID: <248956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248956
X-GitHub-Login: L3Nya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
After [this commit](https://github.com/NixOS/nixpkgs/commit/bec27fabee7ff51a4788840479b1730ed1b64427) Zoneminder module partially broke. If you don't set `cfg.storageDir` the system won't build.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Enable `services.zoneminder` module.
2. Do not set `services.zoneminder.storageDir` option or make it `null`.
3. Try to build

### Build output
```console
… while calling anonymous lambda

 at /nix/store/63s5a8i5vsrf5wkmfzvk5hyiim24p2jr-source/nixos/modules/services/misc/zoneminder.nix:25:39:

   24|
   25|   dirs = dirList: [ dirName ] ++ map (e: "${dirName}/${e}") dirList;
     |                                       ^
   26|

error: cannot coerce a list to a string
```
### Expected behavior
It builds.

### Additional context
This happened probably because of a typo: `lib.optional` instead of `lib.optionals`.

### Notify maintainers

@Stunkymonkey

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ $ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.36, NixOS, 23.11 (Tapir), 23.11.20230704.78419ed`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.1`
 - nixpkgs: `/nix/store/2p1jsxsxv0d0gkybanb5acbpi7sr6rjw-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/248956
