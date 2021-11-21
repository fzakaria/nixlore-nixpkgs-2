From: "unclechu" <unclechu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-unstable: broken adwaita-dark for Qt apps
Date: Sun, 21 Nov 2021 04:07:23 +0000
Message-ID: <146837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146837
X-GitHub-Login: unclechu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

After an update from
> 2021-11-11T15:19:50Z
https://releases.nixos.org/nixos/unstable/nixos-21.11pre329341.9e70e9f732f

To
> 2021-11-19T17:00:47Z
https://releases.nixos.org/nixos/unstable/nixos-21.11pre332033.715f6341195

`nheko` (Qt5) fails to use `adwaita-dark` system theme:

> QApplication: invalid style override 'adwaita-dark' passed, ignoring it. Available styles: Windows, Fusion

On the previous unstable release the system theme works fine.

### Steps To Reproduce

Steps to reproduce the behavior:

1. Have this in your `configuration.nix`:

   ``` nix
   qt5 = {
     enable = true;
     platformTheme = "gnome";
     style = "adwaita-dark";
   };
   ```

2. `nix run nixos-unstable.audacious -c audacious` or `nix run nixos-unstable.nheko -c nheko` (any Qt5 application should have this issue)

### Expected behavior

The app should have dark color scheme.

### Screenshots

![2021-11-21 02-15-25](https://user-images.githubusercontent.com/799353/142748938-8f0cee9d-866c-425c-8798-32cabc7d31df.png)

![2021-11-21 01-56-13](https://user-images.githubusercontent.com/799353/142748940-6944ae82-efc8-4ec9-9bc5-10cb6bf02193.png)

### Notify maintainers

Maintainers of `adwaita-qt`: @hedning @jtojnar @dasj19 @maxeaubrey 

### Metadata

```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.2, NixOS, 21.05.4132.24528474d2b (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"nixos, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:

```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
  - adwaita-qt

# a list of nixos modules affected by the problem
module:
  - qt5
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/146837
