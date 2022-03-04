From: "kfiz" <kfiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: boost: needsUserConfig setting not compatible with enableStatic on Darwin
Date: Fri, 04 Mar 2022 02:37:29 +0000
Message-ID: <162699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162699
X-GitHub-Login: kfiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Currently in `generic.nix` needsUserConfig is set when `isDarwin` is true: 
https://github.com/NixOS/nixpkgs/blob/9ff63d04ed4bc8f2fce2c537349f432e5ef298e7/pkgs/development/libraries/boost/generic.nix#L71

This is not specific enough as this is not compatible with `enableStatic` and looking at the rest of the code should probably only be set when `isDarwin && enableShared` is true. I've tested the latter by building boost 1.77 on Darwin and it compiled successfully.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Build boost 1.77 on Darwin with `enableStatic`

### Expected behavior
Should build

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers
@hjones2199 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-darwin"`
 - host os: `Darwin 21.3.0, macOS 10.16`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.6.0pre20211217_6e6e998`
 - channels(louis): `"darwin, home-manager, nixpkgs-21.03pre269485.a58a0b5098f"`
 - nixpkgs: `/Users/louis/dev/projects/nixos/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/162699
