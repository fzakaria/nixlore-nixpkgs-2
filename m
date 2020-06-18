From: "confususs" <confususs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot access :FZF from within neovim anymore
Date: Thu, 18 Jun 2020 06:48:51 +0000
Message-ID: <90715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90715
X-GitHub-Login: confususs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

This problem started after I updated using `nixos-rebuild switch` and `home-manager switch`.

I'm using the following packages together:

Snippet from my configuration.nix

```
..
environment.systemPackages = with pkgs; [
  ...
  fzf
  ..
];
```

Snippet from my home.nix
```
  programs.neovim = {
    enable = true;
    vimAlias = true;

    configure = {
      customRC = builtins.readFile ./init.vim;
      vam.knownPlugins = pkgs.vimPlugins;
      vam.pluginDictionaries = let 
        names = [
           ..
          "fzf-vim"
           ..
        ];
       in map (name: { inherit name; }) names;
    };
  };
```

### Steps to reproduce

1. Open neovim
1. Call :FZF
1.  Not an editor command: FZF

## Technical details
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.43, NixOS, 20.09pre229870.22c98819ccd (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels(root): `"nixos-20.09pre229870.22c98819ccd"`
 - channels(ard): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

I don't really know where the issue is coming from, maybe the fzfWrapper is not correctly wrapping & exposing fzf anymore? Thank you!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/90715
