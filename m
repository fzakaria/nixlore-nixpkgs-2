From: "mateusauler" <mateusauler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wl-clipboard: Missing dependency xdg-mime, provided by xdg-utils
Date: Thu, 24 Aug 2023 23:37:09 +0000
Message-ID: <251261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/251261
X-GitHub-Login: mateusauler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`wl-clipboard` needs the `xdg-mime` program, provided by `xdg-utils`, to automatically detect the mime-type of the copied data.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Copy an image using wl-copy. eg. `cat image.png | wl-copy`
2. Open a text editor.
3. Paste the contents of the clipboard.
4. Note the raw bytes.

(Optional)

5. Open an image editor. eg. gimp
6. Paste the contents of the clipboard.
7. Note there is no image available.

### Expected behavior
The contents of the clipboard should have the appropriate mime-type ("image/..."). Thus, when pasted into an image editor, should yield an image.

### Notify maintainers

@dywedir
Maybe relevant: @kashw2

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.4.11, NixOS, 23.11 (Tapir), 23.11.20230819.d680ded`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/251261
