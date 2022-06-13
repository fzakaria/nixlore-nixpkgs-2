From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: plasma styles are not found with plasma 5.24 and frameworks >= 5.94
Date: Mon, 13 Jun 2022 07:52:04 +0000
Message-ID: <177482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177482
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

With KDE frameworks 5.94, the metadata for plasma desktop themes is being generated differently (metadata.json and themerc vs metadata.desktop) and thus plasma 5.24.5 is unable to find the themes.

This means that when switching between light and dark themes, konsole (as an example) doesn't update its theme.

It can be observed either by going through systemsettings5 or using `plasma-apply-desktoptheme`.

`strace` shows in case of the latter, that it is looking for metadata.desktop, which is no longer there:

```
access("/run/current-system/sw/share/plasma/desktoptheme/air/metadata.desktop", F_OK) = -1 ENOENT (No such file or directory)                                                    
access("/run/current-system/sw/share/plasma/desktoptheme/breeze-dark/metadata.desktop", F_OK) = -1 ENOENT (No such file or directory)                                                                             
access("/run/current-system/sw/share/plasma/desktoptheme/breeze-light/metadata.desktop", F_OK) = -1 ENOENT (No such file or directory)                                                                            
access("/run/current-system/sw/share/plasma/desktoptheme/default/metadata.desktop", F_OK) = -1 ENOENT (No such file or directory)                                         
access("/run/current-system/sw/share/plasma/desktoptheme/oxygen/metadata.desktop", F_OK) = -1 ENOENT (No such file or directory)
```

When we get frameworks 5.95 (that addresses one metadata bug) and plasma 5.25, we should be fine:
 - https://github.com/NixOS/nixpkgs/pull/173794
 - https://github.com/NixOS/nixpkgs/pull/177475

I'm just creating this issue as an FYI.

Cc: @NixOS/qt-kde

---
GitHub: https://github.com/NixOS/nixpkgs/issues/177482
