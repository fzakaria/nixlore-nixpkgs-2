From: "witchof0x20" <witchof0x20@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nextcloud-client: xdg-mime call doesn't work under certain circumstances
Date: Sat, 26 Feb 2022 01:05:16 +0000
Message-ID: <161901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/161901
X-GitHub-Login: witchof0x20
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Nextcloud client doesn't properly open the folder on clicking the folder icon in some cases.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install `nextcloud-client`
2. Run `nextcloud` with `xdg-mime` not in `PATH`
3. Click tray icon and click the folder icon in the appearing window
4. No folder opens, or it falls back to using something strange like firefox

### Expected behavior
Nextcloud client opens the proper file manager when clicking the file icon

### Screenshots

### Additional context
This seems to be due to https://github.com/nextcloud/desktop/blob/3fd4d5cd4b4ecea8574e4ab7fd2d8f0d0f0b654d/src/gui/openfilemanager.cpp#L58

I think a fix for this would add xdg-utils to dependencies for this package and patch the xdg-mime call here

Referred from: https://github.com/nix-community/home-manager/issues/2671

### Notify maintainers

@Kranzes

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/161901
