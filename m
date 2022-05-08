From: "ebbertd" <ebbertd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Calibre is not using xdg configured programs
Date: Sun, 08 May 2022 08:28:22 +0000
Message-ID: <172043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172043
X-GitHub-Login: ebbertd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Calibre is not using the programs configured in `.config/mimeapps.list`. Instead, when trying to open something from Calibre in an external program the web browser is used.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Select a book entry
2. Right click and select `Open containing folder`
3. The web browser is opened and the folder opened within

### Expected behavior
The expected behavior is that the configured program for the mimetype `inode/directory` is opened, typically a file manager

### Additional context
This can also be reproduced by trying to open a PDF from Calibre. In that case the pdf reader should be opened, not the browser.

Further information in the Calibre forum: https://www.mobileread.com/forums/showthread.php?t=346674

### Notify maintainers
@pSub @AndersonTorres 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.16.20, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.0`
 - channels(root): `"nixos-21.03pre257780.e9158eca70a"`
 - channels(ebbertd): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/172043
