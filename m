From: "anilanar" <anilanar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vscode missing libGLESv2.so, gpu accel disabled
Date: Wed, 09 Aug 2023 20:59:10 +0000
Message-ID: <248200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248200
X-GitHub-Login: anilanar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
With the last [PR that fixed wayland gpu acceleration for vscode](https://github.com/NixOS/nixpkgs/pull/245705), gpu acceleration broke for non-wayland.

Error code: 

```
Failed to load GLES library: /nix/store/pj28fgr2jj4wn5az6x26px6dsbgc09p7-vscodium-1.80.2.23209/lib/vscode/libGLESv2.so
```

I can confirm that I have gpu acceleration working when I pin vscode nixpkgs to https://github.com/NixOS/nixpkgs/commit/e8d56b900b2fb1d2237b5511d8a6e1d544943744 which is the parent commit of https://github.com/NixOS/nixpkgs/pull/245705.

I also tried the following, linking libglvnd's libGLESv2 into vscode directory. The error changed and terminal rendering completely broke with a black screen:

      postInstall = ''
        ln -sf ${pkgs.libglvnd}/lib/libGLESv2.so $out/lib/vscode/libGLESv2.so
      '';
    


### Steps To Reproduce
Steps to reproduce the behavior:
1. Start VScode with the --verbose flag, so it outputs details about the startup and other stuff
2. Notice how it complains about missing libGLESv2.so library.
3. Run code --status to see check that it's indeed using software rendering.

### Expected behavior
VSCode uses gpu acceleration.

### Additional context
See https://github.com/NixOS/nixpkgs/issues/243372

### Notify maintainers

@eadwu @Synthetica9 @maxeaubrey @bobby285271 @Enzime

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.43, NixOS, 23.05 (Stoat), 23.05.20230807.011567f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixos"`
 - channels(aanar): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/248200
