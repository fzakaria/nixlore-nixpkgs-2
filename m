From: "nikp123" <nikp123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Setting XAUTHORITY breaks wrappers
Date: Wed, 21 Jun 2023 21:21:44 +0000
Message-ID: <239054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239054
X-GitHub-Login: nikp123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When setting XAUTHORITY ~~(in an desperate attempt to clean up $HOME)~~, the build-fhsenv-bubblewrap function doesn't forward either the ENV variable or the file path to the Xauthority file. Thus, when using apps that make use of FHS wrappers, such as Lutris, they fail to launch due to failing to authenticate with the X server.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Use ``lightdm`` as the primary display manager.
2. Use the following Nix configuration.
```nix
services.xserver.displayManager.lightdm.extraConfig = ''
    user-authority-in-system-dir=true
'';
```
3. Try to launch lutris via either nix shell or install it via system configuration and then launch it.

### Expected behavior
The Lutris app launches as normal and everything works.

### Screenshots
![image](https://github.com/NixOS/nixpkgs/assets/4696350/de06ef71-7a58-49cf-a338-e63370828440)

### Additional context
Reverting these changes, ie. removing that ``extraConfig`` key avoids this problem.

### Notify maintainers

Don't know who to @ honestly, this is a wrapper issue.

@K900 - via git blame in the ~~[relevant wrapper code](https://github.com/NixOS/nixpkgs/blame/5a2ba3cb695fee2908e0b1e8fc24542b5aa5d08c/pkgs/build-support/build-fhsenv-bubblewrap/default.nix#L217)~~ (not so according to said maintainer)

### Metadata
```console
nikp123@HP-Box ~> nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.3.1-zen1, NixOS, 23.05 (Stoat), 23.05.20230614.ddf4688`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixos-22.11, nixos-unstable, nixpkgs-22.11"`
 - nixpkgs: `/nix/store/bgafiyrvwdrynr2h8p3cm9x32vzj5aww-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/239054
