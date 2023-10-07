From: "ppenguin" <ppenguin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `users.users.<name>.autoSubUidGidRange = true` creates overlapping Ids for normal and system users
Date: Sat, 07 Oct 2023 15:08:09 +0000
Message-ID: <259588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259588
X-GitHub-Login: ppenguin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Setting `users.users.<name>.autoSubUidGidRange = true` for a few normal and a few system users creates overlapping Ids, where it appears that the "counter" starts at the beginning for the system and normal user category.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Set `users.users.<name>.autoSubUidGidRange = true` for a few normal users
2. Set `users.users.<name>.autoSubUidGidRange = true` for a few system users
3. Observe overlapping IDs in `/etc/sub*id`

### Expected behavior

ID ranges count linearly to avoid overlap, considering both system and normal users the same.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.5-zen1, NixOS, 23.11 (Tapir), 23.11.20231004.7131f3c`
 - multi-user?: `yes`
 - sandbox: `relaxed`
 - version: `nix-env (Nix) 2.17.0`
 - nixpkgs: `/nix/store/hcdnrkjkrm30lg62aakdiah076iwjxhl-9gzb6bb0ghi5njm63sghyl7ia47n1ncn-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/259588
