From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pam: add support for pam_gnupg
Date: Wed, 23 Sep 2020 00:17:48 +0000
Message-ID: <97726.c697048423@nixpkgs.nixlore.dev>
In-Reply-To: <97726@nixpkgs.nixlore.dev>
References: <97726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97726#issuecomment-697048423
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```nix
>   security = {
>     pam = {
>       services =
>         let defaults = {
>               gnupg = {
>                 enable = true;
>                 noAutostart = true;
>                 storeOnly = true;
>               };
>             };
>         in {
>           login = defaults;
>           i3lock = defaults;
>           i3lock-color = defaults;
>         };
>     };
>   };
> ```

Why do you need to copy the defaults to each of `login`, `i3lock`, and `i3lock-color`? What's the effect of this?
