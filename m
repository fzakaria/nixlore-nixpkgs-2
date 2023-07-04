From: "dbarrosop" <dbarrosop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixVersions.nix_2_15 and nixVersions.nix_2_16 crash on darwin
Date: Tue, 04 Jul 2023 21:40:39 +0000
Message-ID: <241559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/241559
X-GitHub-Login: dbarrosop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

nixVersions.nix_2_15 and nixVersions.nix_2_16 crash on darwin

### Steps To Reproduce

```console
$ nix-shell -p nixVersions.nix_2_16 --run nix --version

[nix-shell:~]$ nix --version
dyld[35096]: missing symbol called
Abort trap: 6
```

Same with `nix_2_15`. Prior to that they seem to work fine.

### Expected behavior

I'd expect those to work

### Screenshots

N/A

### Additional context

N/A

### Notify maintainers

@eelco @lovesegfault @artturin

### Metadata

```console
nix-shell -p nix-info --run "nix-info -m"
warning: Nix search path entry '/Users/dbarroso/.nixpkgs/overlays/' does not exist, ignoring
dyld[49946]: missing symbol called
 - system: `0`
 - host os: `Darwin 22.5.0, macOS 13.4.1`
 - multi-user?: `no`
 - sandbox: `yes`
dyld[49983]: missing symbol called
 - version: `0`
dyld[49987]: missing symbol called
```

Looks like all `nix-*` break due to the same issue. If it helps, i just ran `nix-channel --update` and I am following nixpkgs-unstable.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/241559
