From: "hab25" <hab25@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [Bug]: `pkgs.man` is attempting to output bold characters even when its output is not a tty
Date: Fri, 11 Nov 2022 20:27:34 +0000
Message-ID: <200753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/200753
X-GitHub-Login: hab25
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`pkgs.man` is attempting to output bold characters even when its output is a tty, which it should not be doing. This prevents its output from being searched with e.g. `grep`.

### Steps To Reproduce
```console
[user@system:~]$ nix --extra-experimental-features "nix-command flakes" run github:hab25/nixpkgs-man-bold-bug\#nixpkgsManGrepTest
```
### Expected behavior
Bold characters should not be outputted when output destination is not is a tty.
### Screenshots
![image](https://user-images.githubusercontent.com/31970961/201425423-e62cce74-f306-4624-9501-879372ae2def.png)
### Additional context
See more details and conveniently reproduce with `nix run` here:
https://github.com/hab25/nixpkgs-man-bold-bug

### Metadata

```console
[hab25@Pop-OS:~]$ nix-shell -p nix-info --run "nix-info -m"
system: "x86_64-linux", multi-user?: yes, version: nix-env (Nix) 2.11.0, channels(root): "", channels(hab25): "nixpkgs", nixpkgs: /home/hab25/.nix-defexpr/channels/nixpkgs
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/200753
