From: "hadilq" <hadilq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: androidenv: updating packages will result in removing recently added packages
Date: Sat, 06 May 2023 17:52:29 +0000
Message-ID: <230371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230371
X-GitHub-Login: hadilq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the problem
As you may know `nixpkgs` keeps the latest versions of packages in the [repo.json](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/mobile/androidenv/repo.json) file. To update them, as the [README](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/mobile/androidenv/README.md) explained, we can run some commands and they'll update [repo.json](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/mobile/androidenv/repo.json) automatically, based on fetched XML files. The result will looks like the [PR](https://github.com/NixOS/nixpkgs/pull/230367) which I created today.

The problem is some packages that are recently added, will be removed too soon. For instance, take a look at [version 33.0.3 of platform-tools](https://github.com/NixOS/nixpkgs/blame/master/pkgs/development/mobile/androidenv/repo.json#L14576) which was added only 5 months ago, but it'll be replaced automatically with [version 34.0.1](https://github.com/NixOS/nixpkgs/pull/230367/commits/8e952a9e1ebd59706c8545c1a055e720eea2dfac#diff-42fb41af9a8a616f72ac694e3be5d68b88fd46076395cb1fb3de82b99f6b15b1R15071). But when you compare this behavior with a standard Android SDK installation, if you installed version 33.0.3, it'll stay on the disc, with peace, even after it's removed from the XML files.

### Steps To Reproduce
Just follow the [README](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/mobile/androidenv/README.md) file to update the packages.

### Expected behavior
I expect this implementation works as similarly as possible to the standard Android SDK installation. There could be a lot of strategies to solve such a problem, however, I created a [PR](https://github.com/NixOS/nixpkgs/pull/227666) that added a two years delay to removing packages from the [repo.json](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/mobile/androidenv/repo.json) file, after it's removed from XML files. Obviously by creating this issue I wanted to gather feedbacks and possible reviewers.

### Notify maintainers
@numinit @Ekleog @Stunkymonkey @jakobkukla @VergeDX @Artturin

### Metadata
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.8, NixOS, 22.11 (Raccoon), 22.11.2050.cc4bb87f545`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `"nixos-22.11, nixos-hardware"`
 - channels(hadi): `"home-manager-22.11.tar.gz"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/230371
