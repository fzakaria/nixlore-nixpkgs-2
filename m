From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Setting p10k theme for zsh not works
Date: Thu, 13 Jan 2022 10:58:18 +0000
Message-ID: <154696.c1012026159@nixpkgs.nixlore.dev>
In-Reply-To: <154696@nixpkgs.nixlore.dev>
References: <154696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154696#issuecomment-1012026159
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> First, I setup plugins in zsh

https://search.nixos.org/options?channel=unstable&from=0&size=50&sort=relevance&type=packages&query=zsh.plugins

Are you doing this in home-manager ??

https://rycee.gitlab.io/home-manager/options.html#opt-programs.zsh.plugins

you should really ask this in the home-manager repo or matrix, but this is what I have that works:

```
programs.zsh = {
    initExtraBeforeCompInit = ''
      # p10k instant prompt
      P10K_INSTANT_PROMPT="$XDG_CACHE_HOME/p10k-instant-prompt-''${(%):-%n}.zsh"
      [[ ! -r "$P10K_INSTANT_PROMPT" ]] || source "$P10K_INSTANT_PROMPT"
    '';

    plugins = with pkgs; [
      {
        file = "powerlevel10k.zsh-theme";
        name = "powerlevel10k";
        src = "${zsh-powerlevel10k}/share/zsh-powerlevel10k";
      }
      {
        file = "p10k.zsh";
        name = "powerlevel10k-config";
        src = ../../config/zsh/p10k;
      }
    ];

# ... etc
 ```
