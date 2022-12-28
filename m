From: "hadilq" <hadilq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Androidenv is missing cmdline-tools
Date: Wed, 28 Dec 2022 02:27:01 +0000
Message-ID: <208047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208047
X-GitHub-Login: hadilq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**
I noticed the tools in Android SDK is obsolete now, so I tried to add the cmdline-tools to the sdk and make sure the avdmanager is working properly. All my work is in https://github.com/hadilq/nixpkgs/tree/android-sdk/refactor-to-fix-problems branch, but right now it has problems to create a PR. So I'll create multiple PRs to merge the changes. However, these changes related to other problems as well:

- mkrepo.rb missed while merging packages, so there's a fix related to this problem in that branch.
- Fix mips-android-sysimage-license
- Fix system image download url for default type
- Missing package.xml in packages by generating them
- Just one example for shell.nix, so here I add two others
- Add cmdline-tools and patcher
- Update all package versions
- Update platform-tools to depend on libc++
- Fix problem with avdmanager when trying to create an avd, to do so replaced deploy-androidpackage.nix with deploy-androidpackages.nix to handle deplying multiple system images with the same apiVersion and type in one derivation
- Fix example/android-sdk-with-emulator-shell.nix to work as expected

This is my first contribution here so please feel free to let me know how many PRs are suitable for these changes, with what order, or any other concerns. Have to mention that it was fun to work with Nix.

**Notify maintainers**
@jakobkukla @Artturin

**Metadata**
It's only tested on NixOS  22.05

References:
- [avdmanager](https://developer.android.com/studio/command-line/avdmanager?hl=id)
- [cmdline-tools](https://developer.android.com/studio/command-line)
- [changes branch](https://github.com/hadilq/nixpkgs/tree/android-sdk/refactor-to-fix-problems)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/208047
