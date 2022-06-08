From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: loslesscut-bin crashes at startup
Date: Wed, 08 Jun 2022 22:30:52 +0000
Message-ID: <176962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176962
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Losslesscut crashes at startup due to missing `--disable-seccomp-filter-sandbox`

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix-shell -p losslesscut-bin` 
2. `losslesscut` # crash
3. `losslesscut --disable-seccomp-filter-sandbox`  # works

### Expected behavior
Losslesscut works out-of-the-box.

`pkgs/applications/video/losslesscut-bin/appimage.nix` probably just needs a 
`wrapProgram $out/bin/${nameExecutable} --add-flags "--disable-seccomp-filter-sandbox"`
in `extraInstallCommands`.

### Notify maintainers
@ShamrockLee

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.43, NixOS, 22.05 (Quokka), 22.05.git.fc189538fd8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"home-manager-22.05.tar.gz, mypkgs, nixos-22.05, nur, unstable"`
 - channels(markus): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/176962
