From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: systemd 252 oomkills entire sessions if a single process is reaped
Date: Sat, 14 Jan 2023 10:58:21 +0000
Message-ID: <210680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210680
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

[systemd 252 kills the entire user session when a single process is reaped](https://github.com/systemd/systemd/issues/25376). this is obviously very intrusive and can cause a bunch of work to be lost if, say, a browser runs away with all your memory. an upstream [fix](https://github.com/systemd/systemd/pull/25385) is available and should probably be backported to unstable and 22.11.

### Steps To Reproduce
Steps to reproduce the behavior:
1. use systemd 252
2. `tail /dev/zero`
3. watch your login session disappear

### Expected behavior
`tail` gets oomkilled, session survives.

### Notify maintainers
@NixOS/systemd 

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.1, NixOS, 23.05 (Stoat), 23.05.20221229.677ed08`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.12.0`
 - nixpkgs: `/nix/store/7m0y4s8bd0pj7mazwdxrwa2m14hplims-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/210680
