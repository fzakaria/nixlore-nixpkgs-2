From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Noto-fonts: switch to variable fonts
Date: Sat, 02 Apr 2022 18:06:38 +0000
Message-ID: <166953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166953
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

This is a follow up to https://github.com/NixOS/nixpkgs/pull/166600 and the comment in https://github.com/NixOS/nixpkgs/blob/a0a77f1c738384eb82560b9d359e27afb35c4dfc/pkgs/data/fonts/noto-fonts/default.nix#L34

AFAICT, just like the variable fonts are best for CJK, they are the best version to use for all the other Noto fonts too. This is what [Fedora thinks](https://fedoraproject.org/wiki/Changes/VariableNotoFonts#Benefit_to_Fedora). The variable fonts save a lot of disk space (10.94MiB vs 1.02MiB for Sinhala) and provide all variations, as well as enabling custom font variations in software that supports them.

I was wondering about hinting but it seems that all that's [happening](https://github.com/googlefonts/noto-source/blob/main/scripts/notobuilder.py#L46) is [ttfautohint](https://github.com/googlefonts/gftools/blob/0ede0eb58feeb0b44ad9ef9fb0ea7987a9b2b3ef/Lib/gftools/builder/autohint.py#L97). ttfautohint is built into FreeType so I think it gets run on Linux regardless for TTF fonts.

Now, the Adobe CFF renderer for OTF is better than the TTF renderer, and ideally we would get OTF variable fonts like with CJK. But those aren't available at the moment.

unhinted/slim-variable-ttf is a variable font with only 400 (Regular) through 700 (Bold) on the weight axis, prepared for Android system UI use ([script](https://github.com/googlefonts/noto-source/blob/main/misc_scripts/slimmer-vfs.sh#L20), [doc note](https://github.com/notofonts/noto-docs/issues/3)), it's smaller at 353 KB vs 1.03MB. Since we ship Light (300) in the main noto-fonts package I think we want the full range. Although Fedora [chose](https://src.fedoraproject.org/rpms/google-noto-fonts/blob/rawhide/f/google-noto-fonts.spec#_940) the slim, the savings from removing weights seems small IMO.

I'm opening this now but I think we should wait a week or two before switching over the fonts, in case there is more fallout from the variable CJK switch.

### Notify maintainers
cc @midchildan since you've been writing all the patches recently

---
GitHub: https://github.com/NixOS/nixpkgs/issues/166953
