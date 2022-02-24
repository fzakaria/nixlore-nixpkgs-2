From: "exzombie" <exzombie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] linuxPackages.rtl88x2bu: switch to the new, maintained repo
Date: Thu, 24 Feb 2022 18:04:20 +0000
Message-ID: <161698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161698
X-GitHub-Login: exzombie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The new repo has the same maintainer and is the continuation of the repo
used prior to this commit.

Closes #147053

I think this should be backported to 21.11 to extend its hardware support. As it is a continuation of the old repo, I don't expect any more breakage than from a normal update.

###### Motivation for this change

The repo currently used is not maintained anymore and does not support some of the network adapters using the rtl88x2bu chipset. See #147053

###### Things done

- Built on platform(s)
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin

- [X] Tested, as applicable:
  - This is a driver, and I'm not aware of any automated tests in NixOS. I described how I tested this [in this comment](https://github.com/NixOS/nixpkgs/issues/147053#issuecomment-1045980340).
  - In addition to the above, I tested the specific commit in this PR on top of 21.11 before cherry-picking it to master.
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - I don't expect breaking changes, so I did not update Release notes.
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/161698
base-commit: ff520dc74689fa9397b2d7ae4d96eb30feabd024
