From: "KiruyaMomochi" <KiruyaMomochi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `qrenderdoc` in renderdoc package: Segmentation fault
Date: Tue, 22 Nov 2022 03:49:43 +0000
Message-ID: <202291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202291
X-GitHub-Login: KiruyaMomochi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I tried to run `qrenderdoc` from `renderdoc` package, but I always get "Segmentation fault" (`SIGSEGV`). On the other hand, `renderdoccmd` command works correctly.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix profile install nixpkgs#renderdoc`
2. `qrenderdoc`
3. Get `fish: Job 1, 'qrenderdoc' terminated by signal SIGSEGV (Address boundary error)`

### Expected behavior

The software runs correctly with GUI shown on my screen.

### Screenshots

N/A

### Additional context

- I also have tried #191978 from @jansol but it does not work too.
- I tried setting CMake built type to debug, but still can't get function signature from stack trace, so maybe this problem come from other place?
- [strace log](https://github.com/NixOS/nixpkgs/files/10063291/qrenderdoc-strace.log)

### Notify maintainers

No maintainers.

### Metadata

```console
kyaru@gourmet ~/Project> nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.79, NixOS, 22.11 (Raccoon), 22.11.20221121.af50806`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `"nixos"`
 - channels(kyaru): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/202291
