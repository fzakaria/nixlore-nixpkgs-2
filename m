From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Ancient bitmap Lucida fonts are included when unfree packages and xserver are enabled
Date: Fri, 18 Feb 2022 18:35:56 +0000
Message-ID: <160740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160740
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
https://github.com/NixOS/nixpkgs/blob/3ddc71525fd0d12083620b8d2b181f62e73ffff0/nixos/modules/config/fonts/fonts.nix#L41-L47

Bitmap Lucida fonts are included if `config.services.xserver.enable` and `config.nixpkgs.config.allowUnfree` are enabled.

I think it would be better if these bitmap fonts were not included at all. When a website like XKCD asks for Lucida and you get these bitmap fonts it's not great.

It's confusing having an issue like this which only happens when `allowUnfree` is enabled as it's less obvious where they are coming from.

See https://discourse.nixos.org/t/cant-make-lucida-font-work-with-home-manager/14143 for some discussion.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Enable `services.xserver.enable`
2. Enable `nixpkgs.config.allowUnfree`
3. You now have bitmap lucida fonts

### Expected behavior
Never include these fonts by default.  
Maybe also add an option to the fonts module to allow disabling the fonts that get included if `xserver.enable` is set.

### Screenshots
Here is an example of what these look like:
![](https://discourse.nixos.org/uploads/default/original/2X/c/c5d27e4466486add021860a235a9f5cc9f3dcfe8.png)

### Notify maintainers
No maintainers, last touched by @rnhmjoj 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.19-xanmod1-tt, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.7.0pre20220127_558c4ee`
 - channels(root): `"nixos-21.11.333896.a640d8394f3"`
 - channels(lun): `""`
 - nixpkgs: `/etc/nix/path/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/160740
