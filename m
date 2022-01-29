From: "Valodim" <Valodim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rxvt-unicode-emoji: variant of rxvt-unicode with emoji support
Date: Sat, 29 Jan 2022 13:19:26 +0000
Message-ID: <157283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157283
X-GitHub-Login: Valodim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Add `rxvt-unicode-emoji` variant of `rxvt-unicode`, which has emoji support :tada:

The relevant patches for wide glyph support [date back to 2014](https://github.com/blueyed/PKGBUILD-rxvt-unicode-wide/commit/a7241b714da18259621a8d404817ac60f8849ee8) where they had been rejected by upstream. They have since been maintained by various packagers. 

**Note:** While this package works for me without any apparent issues, I do not have deep enough knowledge of the rxvt-unicode codebase or xft font rendering to really attest to their quality or security. That said, I do believe emoji support is a valuable feature, and the patches have been in fairly widespread use for a long time. I think a variant is a good compromise for users who care about the feature.

###### Things done

I adapted the patches from [rxvt-unicode-truecolor-wide-glyphs](https://aur.archlinux.org/packages/rxvt-unicode-truecolor-wide-glyphs/) AUR package for rxvt-unicode 9.30, and packaged them into a variant of rxvt-unicode. I took care to do this in such a way that the original derivation is unchanged when emojiSupport isn't set to true.

Tested locally as such:

```
result/bin/urxvt -fn 'xft:BitstreamVeraSansMono Nerd Font Mono:pixelsize=18,xft:Noto Color Emoji:size=12' -e sh -c 'echo works as expected 👍; sleep 3'
```

Where the first font is used for text rendering (replace with any you like), then [noto](https://github.com/googlefonts/noto-emoji) is used as a fallback for emoji glyphs.

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/157283
base-commit: 03e099b564ea6f78513a89c0c30b68d010e26b3e
