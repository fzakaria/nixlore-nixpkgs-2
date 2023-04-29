From: "NorfairKing" <NorfairKing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `ec2-metadata` from `amazon-ec2-utils` uses `/bin/bash`
Date: Sat, 29 Apr 2023 09:04:27 +0000
Message-ID: <228878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228878
X-GitHub-Login: NorfairKing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

```
$ ec2-metadata
-bash: /run/current-system/sw/bin/ec2-metadata: /bin/bash: bad interpreter: No such file or directory
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. ~~Have an EC2 instance with nixos~~ This also fails on non-ec2 machines.
2. Run `nix-shell -p amazon-ec2-utils`
3. Run `ec2-metadata`


### Notify maintainers

@ketzacoatl @thefloweringash

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.72, NixOS, 22.11 (Raccoon), 22.11.20230426.15b7580`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `""`
 - nixpkgs: `/nix/store/a9hr2rr2wqjpqf8zh7yhfj1rwihb3l2v-l1pcr9dcksvar6l42djnm2gcqmszs4il-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/228878
