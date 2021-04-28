From: "evalexpr" <evalexpr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pcscd: fails to start
Date: Wed, 28 Apr 2021 21:42:49 +0000
Message-ID: <121088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121088
X-GitHub-Login: evalexpr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

`pcscd` seems to be broken.

When enabling `pcscd` via `services.pcscd.enable` it doesn't seem to find the correct config file (namely `/etc/reader.conf`) and instead seemingly tries a few files in the `/etc` dir one by one until it eventually fails.

**To Reproduce**
Steps to reproduce the behavior:
1. Enable `pcscd` via `services.pcscd.enable`
2. Rebuild
3. Note that the service does not start and instead the journal is filled with errors

**Expected behavior**
The `pcscd` service starts and is usable with a Yubikey

**Screenshots**

Output of running the command in the service file manually:

![image](https://user-images.githubusercontent.com/23485511/116475840-4b6b6680-a872-11eb-9d4a-1cda2e7bcb77.png)

More logs, seeing it try different files in `/etc` and then failing to remove the pid file it didn't create:

![image](https://user-images.githubusercontent.com/23485511/116475919-6342ea80-a872-11eb-9db1-dea57383c951.png)

**Additional context**

cc @colemickens who also encountered this issue

**Notify maintainers**

@peterhoeg via git blame

**Metadata**

```
- system: `"x86_64-linux"`
 - host os: `Linux 5.11.14, NixOS, 21.05.20210428.267761c (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210326_dd77f71`
 - channels(root): `"nixos-21.03pre246062.420f89ceb26"`
 - channels(evalexpr): `"home-manager, nixos-hardware"`
 - nixpkgs: `/nix/store/18hpwqzfcjdwfn1p69x7rl4sf7yjs7ak-zs7vn9p5zygl1mhrgx5m83v3y65glhsf-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/121088
