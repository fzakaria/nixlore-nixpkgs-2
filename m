From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pkgs.dockertools.buildLayeredImage: customisable layering strategy
Date: Wed, 20 Aug 2025 19:37:24 +0000
Message-ID: <122608.c3207818417@nixpkgs.nixlore.dev>
In-Reply-To: <122608@nixpkgs.nixlore.dev>
References: <122608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122608#issuecomment-3207818417
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @h0nIg I’m AFK now, but the following, for example, should work:
> 
> ```nix
> [
>     ["subcomponent_in" [my_app]]
>     ["over" "rest" ["pipe" [
>         ["subcomponent_out" [pkgs.python3]]
>         ["over" "rest" ["pipe" [
>             ["popularity_contest"]
>             ["split_every" 5]
>         ]]]
>     ]]]
>     ["reverse"]
> ]
> ```

@adrian-gierakowski i would appreciate an example which works with split_every in combination of limit_layers. I would like to solve:

- split less frequent paths out, place them in the beginning
- split every 5 derivations, and use up to x layers
