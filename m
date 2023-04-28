From: "Garmelon" <Garmelon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/neovim: add runtime file to etc/xdg/nvim
Date: Fri, 28 Apr 2023 11:16:42 +0000
Message-ID: <221832.c1527412085@nixpkgs.nixlore.dev>
In-Reply-To: <221832@nixpkgs.nixlore.dev>
References: <221832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221832#issuecomment-1527412085
X-GitHub-Login: Garmelon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR broke the case where you set only `programs.neovim.runtime.<name>.text` and not `.source` like this:
```nix
programs.neovim = {
  enable = true;
  runtime."ftplugin/markdown.vim".text = ''
    setlocal shiftwidth=2 expandtab
  '';
};
```
The error message I get is this:
```
error: The option `programs.neovim.runtime."ftplugin/markdown.vim".source' is used but not defined.
```
It seems to me like the default source by `environment.etc` is not generated for some reason.

I've tried and failed to fix this. I tried adding back this bit of code, but it only lead to a different error:
https://github.com/NixOS/nixpkgs/blob/418fda2293cd70c343a0299c5cca39b61e3fb4cc/nixos/modules/programs/neovim.nix#L152-L154
```
error: The option `environment.etc."xdg/nvim/ftplugin/markdown.vim".source' has conflicting definition values:
       - In `/nix/store/hiqzxg9bwd2dfrkvrrsy9s6j6kvikrv8-source/nixos/modules/system/etc/etc.nix': <derivation etc-markdown.vim>
       - In `/nix/store/hiqzxg9bwd2dfrkvrrsy9s6j6kvikrv8-source/nixos/modules/programs/neovim.nix': <derivation neovim-runtimemarkdown.vim>
```
The same error also occurs when I try to do the same thing that `environment.etc´ does here:
https://github.com/NixOS/nixpkgs/blob/4f9626b6dd098154c6e0ead13855fe01a8829186/nixos/modules/system/etc/etc.nix#L175-L178

Making the `source` option in `neovim.nix` nullable with a default of `null` also doesn't work because then `environment.etc` complains that the option has an invalid value.

Should I open a separate issue for this?
