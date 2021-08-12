From: "pvonmoradi" <pvonmoradi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/25] Create embedded directory in pkgs/development/ and move embedded-dev-related software there
Date: Thu, 12 Aug 2021 19:02:13 +0000
Message-ID: <133653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133653
X-GitHub-Login: pvonmoradi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Since `pkgs/development` already contains domain specific directories like `mobile/` and `web/`, I thought it'd be neater to introduce an `embedded/` dir to put packages related to embedded development there. 
This commit only does so for `openocd` but if the community is OK with this move, we can do the same for the following and add commits:  
```
embedded/
├── arduino
│   ├── arduino-ci
│   │   └── default.nix
│   ├── arduino-cli
│   │   └── default.nix
│   ├── arduino-core
│   │   ├── default.nix
│   │   └── downloads.nix
│   ├── arduino-mk
│   │   └── default.nix
│   └── ino
│       └── default.nix
├── blackmagic
│   ├── default.nix
│   └── helper.sh
├── openocd
│   └── default.nix
├── platformio
│   ├── chrootenv.nix
│   ├── core.nix
│   ├── default.nix
│   ├── fix-searchpath.patch
│   ├── missing-udev-rules-nixos.patch
│   └── use-local-spdx-license-list.patch
└── stm32
    ├── betaflight
    │   └── default.nix
    └── inav
        └── default.nix
```

###### Things done
not tested

---
GitHub: https://github.com/NixOS/nixpkgs/pull/133653
base-commit: 13e8d98ae8f6770e86b17e252467de7e3f74d51a
