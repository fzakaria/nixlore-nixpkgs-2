From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Iosevka: missing webfonts
Date: Fri, 22 Jul 2022 13:00:50 +0000
Message-ID: <182465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182465
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Not strictly a bug, but other types of issue didn't fit.
The iosevka package is missing the webfont and has no option to include it

### Steps To Reproduce
Steps to reproduce the behavior:
1. build the `iosevka` package
2. Look at the files inside

### Expected behavior
Either have the webfont files included per default or include them optionally

### Additional context

The font is build [here](https://github.com/NixOS/nixpkgs/blob/c93e5ab157b45adbb6165bd85a9d8f67e49ff31d/pkgs/data/fonts/iosevka/default.nix#L103) using this command
```
npm run build --no-update-notifier -- --jCmd=$NIX_BUILD_CORES ttf::$pname >/dev/null
```
To include the other formats like the webfont variant, the command would have to be:
```
npm run build --no-update-notifier -- --jCmd=$NIX_BUILD_CORES contents::$pname >/dev/null
```
There are even more variants documented [here](https://github.com/be5invis/Iosevka/blob/master/doc/custom-build.md#customized-build) but I think the option to include all of them with `contents::..` would be useful. 
My usecase is using the webfont as part of building a static blog.


### Notify maintainers
@cstrahan @jfrankenau @ttuegel @babariviere @rileyinman @AluisioASG 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.53, NixOS, 22.11 (Raccoon), 22.11.20220714.8591f14`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.9.1`
 - channels(root): `""`
 - channels(pinpox): `"home-manager"`
 - nixpkgs: `/nix/store/xd5ma751ipnmx4vfli808rl1gsc6gp0y-source````

---
GitHub: https://github.com/NixOS/nixpkgs/issues/182465
