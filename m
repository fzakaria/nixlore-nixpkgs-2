From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spaceship-prompt: install prompt_spaceship_setup
Date: Wed, 05 Aug 2020 12:37:08 +0000
Message-ID: <94604.c669168080@nixpkgs.nixlore.dev>
In-Reply-To: <94604@nixpkgs.nixlore.dev>
References: <94604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94604#issuecomment-669168080
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> does this make available a function to setup spaceship ?

Yes, in home-manager I'd set
```
programs.zsh = {
  plugins = [ {
      name = "spaceship-prompt";
      src = "${pkgs.spaceship-prompt}/share/zsh/site-functions";
  } ];
  initExtra = ''
    autoload -U promptinit; promptinit
    prompt spaceship
  ''
};
```

> Note that there is a home-manager module.

No, there's only a starship module. But I've found starship to be even slower when in a git checkout of Nixpkgs.
