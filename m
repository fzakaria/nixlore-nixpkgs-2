From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Any config change will cause a doc rebuild with documentation.nixos.includeAllModules
Date: Tue, 20 Jun 2023 08:28:27 +0000
Message-ID: <238726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/238726
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

On any deploy with a config change, the manual pages get rebuilt when `documentation.nixos.includeAllModules = true;`

### Steps To Reproduce
Steps to reproduce the behavior:
1. set `documentation.nixos.includeAllModules = true`
2. build profile 2x. The second time it won't build anything
3. change a setting that doesn't change the list of enabled modules
4. build profile. It will build your change + the manual

### Expected behavior

The manual only gets rebuilt if the option descriptions change.

### Additional context

NixOS 23.05

### Notify maintainers

@arianvp 

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.31, NixOS, 23.05 (Stoat), 23.05.20230618.572d269`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.1`
 - nixpkgs: `/run/current-system/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/238726
