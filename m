From: "zanculmarktum" <zanculmarktum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't set console font in 21.05
Date: Thu, 03 Jun 2021 16:01:47 +0000
Message-ID: <125521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125521
X-GitHub-Login: zanculmarktum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I use the exact same `configuration.nix` from the previous version (`20.09`).

My `configuration.nix`:
```
{ options, pkgs, ... }:

{
  console = {
    font = "ter-112n";
    packages = options.console.packages.default ++ [ pkgs.terminus_font ];
  };
  environment.pathsToLink = [
    "/share/consolefonts"
  ];
}
```
The issue is that it simply doesn't change the console font to Terminus despite the necessary options have been defined.

I'd argue it's caused by the `setfont` not being able to locate the font (despite it's already in `/run/current-system/sw/share/consolefonts/ter-112n.psf.gz`), i.e.
```
# setfont ter-112n
setfont: ERROR setfont.c:421 kfont_load_font: Unable to find file: ter-112n
```
But it works if I enter the full path, i.e.
```
# setfont $(nix-build --no-out-link '<nixpkgs>' -A terminus_font)/share/consolefonts/ter-112n.psf.gz
```
**Notify maintainers**

@davidak

**Metadata**

 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.37, NixOS, 21.05.20210601.5237039 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210503_6d2553a`
 - channels(root): `"nixos-21.05.641.5237039cc1e"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/125521
