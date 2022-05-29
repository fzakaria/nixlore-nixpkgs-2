From: "est31" <est31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Update to 22.05 beta errors on configuration.nix
Date: Sun, 29 May 2022 05:54:15 +0000
Message-ID: <175245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175245
X-GitHub-Login: est31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I have the following overlay in my configuration.nix:

```nix
vim = super.vim_configurable.override {
  name = "vim";
  vimrcConfig.customRC = ''
    set mouse-=a
  ''; guiSupport = false; };
```

It worked fine on Nix OS 21.11, and before. When trying to update to the 22.05 beta, I am getting an error though:

```
error: anonymous function at /nix/store/r57zz35hfd9ag8jxcywxvhdyj8kgc7is-nixos-22.05beta67.6efc186e607/nixos/pkgs/applications/editors/vim/configurable.nix:1:1 called with unexpected argument 'name'
```

The changelog suggests I should use `customize` now, but if I replace it with customize:

```nix
vim = super.vim_configurable.customize {
  name = "vim";
  vimrcConfig.customRC = ''
    set mouse-=a
  ''; guiSupport = false; };
```

I get:

```
error: 'customize' at /nix/store/r57zz35hfd9ag8jxcywxvhdyj8kgc7is-nixos-22.05beta67.6efc186e607/nixos/pkgs/applications/editors/vim/plugins/vim-utils.nix:413:7 called with unexpected argument 'guiSupport'
```

I also tried going with `override` and removing `name`, but I get a similar error for `customRC` too, so it only works if I remove both. Is there a way I can both disable `guiSupport` and set `customRC`?

I'm filing this as a bug as this was suggested in IRC.

cc vim maintainers @lovek323 @equirosa

---
GitHub: https://github.com/NixOS/nixpkgs/issues/175245
