From: "asheshambasta" <asheshambasta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Iosevka overrides leads to NPM errors.
Date: Sun, 20 Jun 2021 09:41:46 +0000
Message-ID: <127542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127542
X-GitHub-Login: asheshambasta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I'm trying to customize Iosevka currently with:
```
fonts.fonts = with pkgs; [
    fira-code
    fira-code-symbols
    (iosevka.override {
      set = "custom";
      privateBuildPlan = ''
        [buildPlans.iosevka-custom]
        family = "Iosevka Custom"
        spacing = "normal"
        serifs = "sans"
        no-cv-ss = true

        [buildPlans.iosevka-custom.variants.design] 
        capital-a = "curly-serifless"
              '';

    })
    noto-fonts
    noto-fonts-cjk
  ];
```
But this leads to:
```
╰─$ sudo nixos-rebuild switch                                                                                                                                                                                                                             ...
npm ERR! code ELIFECYCLE
npm ERR! errno 1
npm ERR! iosevka@5.0.2 build: `node utility/ensure-verda-exists && verda -f verdafile.js "--jCmd=32" "ttf::iosevka-custom"`
npm ERR! Exit status 1
npm ERR! 
npm ERR! Failed at the iosevka@5.0.2 build script.
npm ERR! This is probably not a problem with npm. There is likely additional logging output above.
```
**To Reproduce**
Steps to reproduce the behavior:
1. Use the font configuration above.
2. `nixos-rebuild`

**Expected behavior**
The build should succeed.

**Notify maintainers**

- @cstrahan
- @jfrankenau
- @ttuegel
- @babariviere
- @rileyinman
- @AluisioASG

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.12.10, NixOS, 21.05.1075.246502ae2d5 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.12`
 - channels(root): `"nixos-21.05.1075.246502ae2d5, oldpkgs-19.03.173676.d1dff0bcd9f"`
 - channels(ashesh): `"home-manager-20.09, nixos-20.09.3975.17b101e29df"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```
Iosevka
```
---

I wish I could be of more help, but I don't really understand how iosevka is packaged with node/npm.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/127542
