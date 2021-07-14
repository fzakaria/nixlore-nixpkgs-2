From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] kanit-font: init at 2020-06-16
Date: Wed, 14 Jul 2021 19:24:24 +0000
Message-ID: <130213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130213
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

There's not enough Thai font options in Nix and [Kanit](https://cadsondemak.github.io/kanit/) is open source and doesn't appear to be in `tlwg`. The build checks out the Kanit git repo from GitHub and copies the prebuilt files into appropriate folders (they don't have "releases"). I'm mostly drawing how this is done by looking at similar fonts. The part that is confusing to me is `name` vs `pname` and if/how `-font` should be added; it doesn't seem too consistent.
```console
$ tree
/nix/store/clqii78x1y81z4fwghksp62ckw4vny3p-kanit-2020-06-16/
└── share
    ├── doc
    │   └── kanit
    │       ├── BRIEF.md
    │       ├── css
    │       │   └── fonts.css
    │       ├── features.html
    │       └── OFL.txt
    └── fonts
        ├── opentype
        │   ├── Kanit-BlackItalic.otf
        │   ├── Kanit-Black.otf
        │   ├── Kanit-BoldItalic.otf
        │   ├── Kanit-Bold.otf
        │   ├── Kanit-ExtraBoldItalic.otf
        │   ├── Kanit-ExtraBold.otf
        │   ├── Kanit-ExtraLightItalic.otf
        │   ├── Kanit-ExtraLight.otf
        │   ├── Kanit-Italic.otf
        │   ├── Kanit-LightItalic.otf
        │   ├── Kanit-Light.otf
        │   ├── Kanit-MediumItalic.otf
        │   ├── Kanit-Medium.otf
        │   ├── Kanit-Regular.otf
        │   ├── Kanit-SemiBoldItalic.otf
        │   ├── Kanit-SemiBold.otf
        │   ├── Kanit-ThinItalic.otf
        │   └── Kanit-Thin.otf
        └── truetype
            ├── Kanit-BlackItalic.ttf
            ├── Kanit-Black.ttf
            ├── Kanit-BoldItalic.ttf
            ├── Kanit-Bold.ttf
            ├── Kanit-ExtraBoldItalic.ttf
            ├── Kanit-ExtraBold.ttf
            ├── Kanit-ExtraLightItalic.ttf
            ├── Kanit-ExtraLight.ttf
            ├── Kanit-Italic.ttf
            ├── Kanit-LightItalic.ttf
            ├── Kanit-Light.ttf
            ├── Kanit-MediumItalic.ttf
            ├── Kanit-Medium.ttf
            ├── Kanit-Regular.ttf
            ├── Kanit-SemiBoldItalic.ttf
            ├── Kanit-SemiBold.ttf
            ├── Kanit-ThinItalic.ttf
            └── Kanit-Thin.ttf
```
###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Relase notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/130213
base-commit: cc31ece9c9a8ff1d35de9decdfdfe49ba22bf284
