From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Neovim plugins missing help docs
Date: Thu, 09 Mar 2023 13:21:05 +0000
Message-ID: <220199.c1462060003@nixpkgs.nixlore.dev>
In-Reply-To: <220199@nixpkgs.nixlore.dev>
References: <220199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220199#issuecomment-1462060003
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

doc is generated via the `vimGenDocHook` maybe it's missing from the close (should be though) or it doesn't work as expected. 
Feel free to have a look, else I will have a look when I've time. I've noticed it too.

Note to myself:  vim plugins depend on vim and neovim because of 
 ```
  toVimPlugin = drv:
    drv.overrideAttrs(oldAttrs: {
      # dont move the "doc" folder since vim expects it
      forceShare = [ "man" "info" ];

      nativeBuildInputs = oldAttrs.nativeBuildInputs or []
      ++ lib.optionals (stdenv.hostPlatform == stdenv.buildPlatform) [
        vimCommandCheckHook vimGenDocHook
        # many neovim plugins keep using buildVimPlugin
        neovimRequireCheckHook
      ];
```
so maybe we should address that too
