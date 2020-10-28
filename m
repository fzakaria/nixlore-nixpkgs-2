From: "AluisioASG" <AluisioASG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zsh-powerlevel10k broken with latest update
Date: Wed, 28 Oct 2020 15:55:38 +0000
Message-ID: <101946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101946
X-GitHub-Login: AluisioASG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

zsh-powerlevel10k depends on an exact version on gitstatus ([v1.2.0 for the latest release](https://github.com/romkatv/powerlevel10k/blob/v1.13.0/gitstatus/build.info#L6)). The recent update of both packages just updated both to the latest releases without checking compatibility.

**To Reproduce**
Steps to reproduce the behavior:
1. Use and set up zsh-powerlevel10k via `${pkgs.zsh-powerlevel10k}/share/zsh-powerlevel10k/powerlevel10k.zsh-theme`
2. See an `[ERROR]: gitstatus failed to initialize.` every time you open a shell

**Expected behavior**
zsh-powerlevel10k should be paired with the correct version of gitstatus, **probably with an assertion to enforce it**. I think we can either **hold back gitstatus updates**, or **keep around a version that works** with powerlevel10k.

**Notify maintainers**
@mmlb @mweinelt

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.104-microsoft-standard, Debian GNU/Linux, 10 (buster)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 3.0pre20201020_e0ca98c`
 - channels(aasg): `"nixos-20.03-20.03.3185.6b5f85a62c4, nixos-20.09-20.09.1489.6a5fea37550, nixos-unstable-21.03pre249162.1dc37370c48, nixpkgs-21.03pre248787.7ad5e816fab"`
 - nixpkgs: `/home/aasg/.nix-defexpr/channels/nixpkgs`

Maintainer information:
```yaml
attribute: [ "gitstatus", "zsh-powerlevel10k" ]
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/101946
