From: "yuuyins" <yuuyins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Installing multiple Eclipse packages leads to collisions and only one XDG desktop item available for app launchers that support XDG desktop items
Date: Sun, 15 May 2022 16:16:19 +0000
Message-ID: <173162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/173162
X-GitHub-Login: yuuyins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Installing multiple Eclipse packages leads to collisions and only one XDG desktop item available for app launchers that support XDG desktop items.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install `eclipses.eclipse-java`, `eclipses.eclipse-modeling`, `eclipses.eclipse-platform`.
2. See collisions, and that only one `eclipse` binary is available to $PATH, and only one XDG desktop item will be shown by an app launcher like rofi

### Expected behavior
No collisions. Have different binaries available in $PATH for running for each package, e.g. eclipse-java, eclipse-modeling, eclipse-platform. Each with its desktop item having different values for the parameters.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
https://github.com/NixOS/nixpkgs/tree/master/pkgs/applications/editors/eclipse
https://github.com/NixOS/nixpkgs/blob/fe8d073af7723da7b981c593e6b4399757aa1b0c/pkgs/applications/editors/eclipse/build-eclipse.nix#L41-L46
https://github.com/NixOS/nixpkgs/blob/fe8d073af7723da7b981c593e6b4399757aa1b0c/pkgs/applications/editors/eclipse/build-eclipse.nix#L10-L18
https://github.com/NixOS/nixpkgs/blob/fe8d073af7723da7b981c593e6b4399757aa1b0c/pkgs/applications/editors/eclipse/build-eclipse.nix#L48-L52

### Notify maintainers

There's no meta.maitainers... So I'm @ according to git blame on the makewrapper and/or desktop item bits

@muradu
@jerith666
@Nervengift
@c0bw3b
@rycee

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.34, NixOS, 22.05 (Quokka), 22.05.20220415.5181d59`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.7.0`
 - channels(root): `"nixos-22.05pre343944.ff377a78794"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/173162
