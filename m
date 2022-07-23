From: "t-gebauer" <t-gebauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: geeqie: missing webp support
Date: Sat, 23 Jul 2022 15:44:55 +0000
Message-ID: <182594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182594
X-GitHub-Login: t-gebauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
[Geeqie](https://github.com/NixOS/nixpkgs/blob/nixos-22.05/pkgs/applications/graphics/geeqie/default.nix) in nixpkgs (version 1.7.3) does not seem to support webp.
- webp images are not displayed
- webp files do not appear in the file viewer
- webp does not appear in the [Preferences : Files : File Types] list

### Steps To Reproduce
Steps to reproduce the behavior:
1. find a webp image (e.g. https://upload.wikimedia.org/wikipedia/commons/a/a1/Johnrogershousemay2020.webp)
2. and open it `geeqie Johnrogershousemay2020.webp`

### Expected behavior
Geeqie displays the image.

### Additional context
[Geeqie supports webp since 1.6](https://github.com/BestImageViewer/geeqie/releases/tag/v1.6)

Adding `libwebp` to buildInputs fixes this.
However, thumbnails are still broken/missing.

`geeqie.overrideAttrs (drv: { buildInputs = drv.buildInputs ++ [libwebp]; })`

### Notify maintainers

@jfrankenau @pSub @markus1189

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
└> nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.40-xanmod1, NixOS, 22.05 (Quokka), 22.05.1711.c06d5fa9c60`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"nixos-22.05, nixos-unstable, unstable"`
 - channels(user): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/182594
