From: "joergdw" <joergdw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Missing `libnss_sss.so.2` where needed.
Date: Fri, 05 May 2023 12:42:08 +0000
Message-ID: <230110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230110
X-GitHub-Login: joergdw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`libnss_sss.so.2` not contained in nix-environment for packages that need them.
Among them:
- [bosh-cli](<https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/applications/networking/cluster/bosh-cli/default.nix#L37>)
- whoami

### Environment
The following environment probably does not matter (apart from not using NixOS) but I include it for completeness:
- OS: Ubuntu 20.04
- Nix: 2.13.2 (single-user-installation)
- direnv: 2.32.1 (used to load shells defined in nix-flakes)

What may matter however: I use a company-linux making use of <https://ubuntu.com/server/docs/service-sssd-ad> to manage users.

### Steps To Reproduce
Steps to reproduce the behavior with `whoami`:
1. Open a terminal where `whoami` is provided by Nix.
2. Execute `whoami`.

Addition: I found the reason using `strace whoami`:
```
[…]
openat(AT_FDCWD, "/nix/store/1nyg1fvhpz8bx3vn3r9f18zhra2rpbx9-glibc-2.37-8/lib/libnss_sss.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (file or directory not found)
[…]
```
### Expected behavior
I expect to see my username.

### Actual behaviour
```sh
% whoami
whoami: cannot find name for user ID <my-user-id>
```
### Additional context
There is a related issue which helped me to find the quick-fix: [#31700](<https://github.com/NixOS/nixpkgs/issues/31700>)

### Quick fix
Using the library from my host-system: `LD_PRELOAD='/lib/x86_64-linux-gnu/libnss_sss.so.2' whoami` works!

The package that provides `libnss_sss.so.2` under the mentioned path is [libnss-sss](<https://packages.ubuntu.com/jammy/libnss-sss>).

### Notify maintainers
For gnu-coreutils (`whoami`): @dasJ
For bosh-cli: @risicle

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
these 2 paths will be fetched (1.10 MiB download, 6.93 MiB unpacked):
  /nix/store/f01r6lmbi7mg0xg80mvzdwqhlmrzvy4v-bash-interactive-5.2-p15
  /nix/store/skjaxjyjqf933mw7pcnhxzms9hk593q9-nix-info
copying path '/nix/store/f01r6lmbi7mg0xg80mvzdwqhlmrzvy4v-bash-interactive-5.2-p15' from 'https://cache.nixos.org'...
copying path '/nix/store/skjaxjyjqf933mw7pcnhxzms9hk593q9-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.0-69-generic, Ubuntu, 20.04.6 LTS (Focal Fossa), nobuild`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(i539286): `"nixpkgs"`
 - nixpkgs: `/sapmnt/home/<redacted>/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/230110
