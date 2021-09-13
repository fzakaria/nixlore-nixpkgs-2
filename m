From: "maydayv7" <maydayv7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GNOME Extension X11 Gestures hardcodes Touchegg path
Date: Mon, 13 Sep 2021 07:48:31 +0000
Message-ID: <137621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137621
X-GitHub-Login: maydayv7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`gnomeExtensions.x11-gestures` (from [nixpkgs](https://search.nixos.org/packages?channel=21.05&show=gnomeExtensions.x11-gestures&from=0&size=50&sort=relevance&type=packages&query=x11+gestures)) is a GNOME extension which searches for the package `touchegg` in `/usr`

Because it can't detect the installed package it sends a notification that the `touchegg` package must be installed, and subsequently does not inhibit the default gestures provided by the package. Also, there is no built-in way to tell it to use another path.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install the `gnomeExtensions.x11-gestures` and `touchegg` (Please see additional context) packages
2. Enable the X11 Gestures extension

### Expected behavior
The extension must recognize the actual path for `touchegg` in `/nix/store` and work properly

### Additional context
Since the `touchegg` package in the repos is extremely outdated (v1.1.1), I am using an [overlay](https://github.com/maydayv7/nixos-config/blob/master/overlays/touchegg.nix) to install the latest version v2.0.11 (see [#116393](https://github.com/NixOS/nixpkgs/pull/116393) for updating the package in the repos).

Also, [#137131](https://github.com/NixOS/nixpkgs/pull/137131) may be relevant

### Maintainers
@piegamesde Extensions maintainer
@JoseExposito Creator of the extension and `touchegg`

### Metadata

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.62, NixOS, 21.05.3021.8b0b81dab17 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.15`
 - channels(v7): `"home-manager-21.05"`
 - channels(root): `"nixos-21.05.3021.8b0b81dab17"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/137621
