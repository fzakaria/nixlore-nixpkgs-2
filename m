From: "Xyz00777" <Xyz00777@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Sat, 02 Aug 2025 16:41:26 +0000
Message-ID: <216245.c3146609938@nixpkgs.nixlore.dev>
In-Reply-To: <216245@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#issuecomment-3146609938
X-GitHub-Login: Xyz00777
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is what I have so far with that, based on examples from arch wiki. It allows you to login from SDDM (possibly other greeters?) using either a password or howdy (to use howdy, you have to press enter on the password prompt) but I couldn't figure out how to use howdy with the cli or the KDE session lock screen.
> 
> ```
> {
> ...
> 
> security.pam.services = {
>     login = {
>       enable = true;
>       rules = {
>         auth = {
>           # was recommended by the arch wiki to continue to allow passwd auth in UIs.
>           pam-unix = {
>             enable = true;
>             control = "sufficient";
>             modulePath = "${pkgs.linux-pam}/lib/security/pam_unix.so";
>             settings = {
>               "try_first_pass" = true;
>               "likeauth" = true;
>               "nullok" = true;
>             };
>             order = config.security.pam.services.su.rules.auth.unix.order - 100;
>           };
>           pam-howdy = {
>             enable = true;
>             control = "sufficient";
>             modulePath = "${pkgs-howdy.howdy}/lib/security/pam_howdy.so";
>             order = config.security.pam.services.su.rules.auth.unix.order - 90;
>           };
>         };
>       };
>     };
>   };
> 
> ...
> }
> ```
> 
> EDIT: `security.pam.howdyAuth = true;` should achieve a similar effect, though that should also be on by default. It did not appear to work when I tried it.

same experience like with the howdyAuth, but was abel to add it into my configuration and works as expected
