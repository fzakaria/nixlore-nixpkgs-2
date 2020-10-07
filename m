From: "Dieken" <Dieken@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: noto-fonts-cjk doesn't include serif fonts
Date: Wed, 07 Oct 2020 10:23:23 +0000
Message-ID: <99940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99940
X-GitHub-Login: Dieken
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

According to https://packages.debian.org/sid/all/fonts-noto-cjk/filelist and https://packages.debian.org/sid/all/fonts-noto-cjk-extra/filelist,  noto-fonts-cjk should have 14 ttc files, but noto-fonts-cjk in nixpkgs downloads NotoSansCJK.ttc.zip from https://github.com/googlefonts/noto-cjk/tree/master, this zip files doesn't include serif fonts.

**To Reproduce**
Steps to reproduce the behavior:
1. nix-env -iA nixos.noto-fonts-cjk
2. fc-list : family | grep 'Noto Serif CJK'

**Expected behavior**

It should output:
```
Noto Serif CJK KR,Noto Serif CJK KR Black
Noto Serif CJK TC,Noto Serif CJK TC ExtraLight
Noto Serif CJK JP,Noto Serif CJK JP Light
Noto Serif CJK KR,Noto Serif CJK KR Medium
Noto Serif CJK SC,Noto Serif CJK SC ExtraLight
Noto Serif CJK JP
Noto Serif CJK KR
Noto Serif CJK TC,Noto Serif CJK TC Black
Noto Serif CJK SC
Noto Serif CJK TC
Noto Serif CJK JP,Noto Serif CJK JP ExtraLight
Noto Serif CJK SC,Noto Serif CJK SC SemiBold
Noto Serif CJK SC,Noto Serif CJK SC Black
Noto Serif CJK KR,Noto Serif CJK KR Light
Noto Serif CJK TC,Noto Serif CJK TC Medium
Noto Serif CJK TC,Noto Serif CJK TC Light
Noto Serif CJK TC,Noto Serif CJK TC SemiBold
Noto Serif CJK JP,Noto Serif CJK JP SemiBold
Noto Serif CJK SC,Noto Serif CJK SC Medium
Noto Serif CJK JP,Noto Serif CJK JP Black
Noto Serif CJK SC,Noto Serif CJK SC Light
Noto Serif CJK JP,Noto Serif CJK JP Medium
Noto Serif CJK KR,Noto Serif CJK KR SemiBold
Noto Serif CJK KR,Noto Serif CJK KR ExtraLight
```

**Notify maintainers**

@mathnerd314 @emily 

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.68, NixOS, 20.03.3087.b4db68ff563 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels(root): `"nixos-20.03"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/99940
