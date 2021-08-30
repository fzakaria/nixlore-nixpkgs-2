From: "ixnij" <ixnij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: warning: name collision in input Nix expressions, skipping '/Users/wu/.nix-defexpr/channels_root/nixpkgs'
Date: Mon, 30 Aug 2021 02:41:49 +0000
Message-ID: <136136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136136
X-GitHub-Login: ixnij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

```console
wu@mbp ~ % nix-env -qa lilypond
warning: name collision in input Nix expressions, skipping '/Users/wu/.nix-defexpr/channels_root/nixpkgs'
lilypond-2.22.1
lilypond-2.22.1
```

### Steps To Reproduce
Steps to reproduce the behavior:
1.  `nix-channel --add https://mirrors.ustc.edu.cn/nix-channels/nixpkgs-unstable nixpkgs`
2. `nix-channel --update`
3.  `nix-env -qa lilypond`

### Expected behavior
the output of "nix-env -qa lilypond" without "warning: name collision in input Nix expressions, skipping '/Users/wu/.nix-defexpr/channels_root/nixpkgs'".

### Additional context
I checked #53482  , but this solution is for nixOS. I removed nix-pkgs unstable and then added it again, which did not solve the problem.

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 20.6.0, macOS 11.5.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.15`
 - channels(root): `"nixpkgs-21.11pre312229.08ef0f28e3a"`
 - channels(wu): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/136136
