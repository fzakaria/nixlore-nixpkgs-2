From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/57] haskellPackages: update stackage and hackage
Date: Sat, 06 Nov 2021 17:00:05 +0000
Message-ID: <144707.c962479662@nixpkgs.nixlore.dev>
In-Reply-To: <144707@nixpkgs.nixlore.dev>
References: <144707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144707#issuecomment-962479662
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, yeah that slipped in. It requires a patch from hlint, but one which
doesn't download from github nicely.

This is better than the previous state in that it at least evaluates...

On Sun, 7 Nov 2021, 12:55 am sterni, ***@***.***> wrote:

> ***@***.**** commented on this pull request.
> ------------------------------
>
> In pkgs/development/haskell-modules/configuration-ghc-9.2.x.nix
> <https://github.com/NixOS/nixpkgs/pull/144707#discussion_r744145753>:
>
> > @@ -218,9 +222,7 @@ self: super: {
>
>    # hlint 3.3 needs a ghc-lib-parser newer than the one from stackage
>    hlint = super.hlint_3_3_4.overrideScope (self: super: {
> -    ghc-lib-parser = overrideCabal self.ghc-lib-parser_9_0_1_20210324 {
> -      doHaddock = false;
> -    };
> -    ghc-lib-parser-ex = self.ghc-lib-parser-ex_9_0_0_4;
> +    ghc-lib-parser = self.ghc-lib-parser_9_2_1_20211101;
> +    ghc-lib-parser-ex = self.ghc-lib-parser-ex_9_2_0_1;
>
> From my testing this doesn't compile this way, have you actually tested
> this change?
>
> —
> You are receiving this because you are on a team that was mentioned.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/144707#pullrequestreview-799459906>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAGRJXHY6GOJJJR5WL4LN53UKVMYNANCNFSM5HNEWCXA>
> .
> Triage notifications on the go with GitHub Mobile for iOS
> <https://apps.apple.com/app/apple-store/id1477376905?ct=notification-email&mt=8&pt=524675>
> or Android
> <https://play.google.com/store/apps/details?id=com.github.android&referrer=utm_campaign%3Dnotification-email%26utm_medium%3Demail%26utm_source%3Dgithub>.
>
>
