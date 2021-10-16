From: "yizhepku" <yizhepku@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: flameshot: autostart doesn't work & bad desktop file
Date: Sat, 16 Oct 2021 12:59:55 +0000
Message-ID: <141873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141873
X-GitHub-Login: yizhepku
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Checklist

- [x] Checked the [nixpkgs master branch](https://github.com/NixOS/nixpkgs)

- [x] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

###### Project name
`nix search` name: flameshot

current version: 0.10.1
desired version: master (7977cbb), see below for explanation

###### Notify maintainers

maintainers: @scode

###### Note for maintainers

Please tag this issue in your PR.

---

Currently, there're two issues that affacts flameshot in NixOS:

1. Autostart doesn't work when the directory `~/.config/autostart` doesn't exist (https://github.com/flameshot-org/flameshot/issues/1975)
2. Desktop file points to `/usr/bin/flameshot` instead of just `flameshot`

I've landed a [PR](https://github.com/flameshot-org/flameshot/pull/1979) that fixes issue 1. To fix issue 2, flameshot needs to be built with cmake flag `-DUSE_LAUNCHER_ABSOLUTE_PATH:BOOL=OFF`. This flag is also newly added (not present in v0.10.1).

We could upgrade right now, or wait for another minor release.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/141873
