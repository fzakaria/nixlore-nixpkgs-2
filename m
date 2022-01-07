From: "twhitehead" <twhitehead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Imagemagick default system font
Date: Fri, 07 Jan 2022 18:02:58 +0000
Message-ID: <153884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153884
X-GitHub-Login: twhitehead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Imagemagick defaults to `helvetica` as [described here](https://github.com/ImageMagick/ImageMagick/issues/2905#issuecomment-737533598) unless a default system font is put into the `policy.xml` file. This breaks applications like `montage` even if you don't use fonts.

### Steps To Reproduce

Assuming you have two png images called `1.png` and `2.png` that you want to combine into a single output `1and2.png` file

```
$ nix run nixos.imagemagick
$ montage 1.png 2.png 1and2.png && echo OK || echo FAILED
montage: unable to read font `helvetica' @ error/annotate.c/RenderFreetype/1425.
FAILED
```
### Expected behavior

Would be great if there a valid default font could be patched into the `etc/ImageMagick-7/policy.xml` file as [described here](https://github.com/ImageMagick/ImageMagick/issues/2905#issuecomment-737536775) so this would just work.

### Notify maintainers

@erictapen @dotlambda 

### Metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.48, NixOS, 21.05.1510.a165aeceda9 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.12`
 - channels(root): `"nixos-21.05.1510.a165aeceda9"`
 - channels(tyson): `"unstable-22.05pre339888.81cef6b70fb"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/153884
