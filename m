From: "thblt" <thblt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: git hooks templates have store paths in their shebangs
Date: Thu, 03 Nov 2022 15:31:10 +0000
Message-ID: <199364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199364
X-GitHub-Login: thblt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
git hooks templates have store paths in their shebangs.

### Steps To Reproduce
Steps to reproduce the behavior:
1. git init whatever
2. cd whatever/.git/hooks
3. observe shebang of *.sample files.  It looks like

``` 
#!/nix/store/p7bpdnxqd3i5hwm92mrscf7mvxk66404-bash-5.1-p16/bin/bash
```

### Expected behavior
The shebang should be portable, like `#!/usr/bin/env bash`

### Notify maintainers
@primeos @wmertens @globin


### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.75, NixOS, 22.11 (Raccoon), 22.11pre422248.412b9917cea`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `"nixos"`
 - channels(thblt): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/199364
