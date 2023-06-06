From: "Dehumanizer77" <Dehumanizer77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Oxidized won't start with NixOS 23.05
Date: Tue, 06 Jun 2023 10:18:48 +0000
Message-ID: <236250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236250
X-GitHub-Login: Dehumanizer77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Oxidized reports "Error loading config: Tried to load unspecified class: Regexp" with the same config which has worked in 22.11 (and version of oxidized did not change between NixOS versions)

### Steps To Reproduce
Steps to reproduce the behavior:
1. start oxidized on NixOS 23.05
2. oxidized does not start and journal shows the error mentioned above

### Additional context
The configuration line which probably causes it is either prompt: !ruby/regexp /^([\w.@-]+[#>]\s?)$/
or delimiter: !ruby/regexp /:/ (under source: csv:)
There is some old issue in Oxidized github which mentiones the error coming up when upgrading Psych from 3.1.0 to 4.0.3: https://github.com/ytti/oxidized/issues/2462 
Since the oxidized package in NixOS is quite old, maybe upgrading to current version might fix the issue. 

### Notify maintainers
@WilliButz 
@nicknovitski 

### Metadata

```console 
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.31, NixOS, 23.05 (Stoat), 23.05pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixos-23.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/236250
