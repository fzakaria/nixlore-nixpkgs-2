From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] newsboat: 2.32 -> 2.33
Date: Wed, 27 Sep 2023 06:01:28 +0000
Message-ID: <257255.rc1338080875@nixpkgs.nixlore.dev>
In-Reply-To: <257255.rc1336850811@nixpkgs.nixlore.dev>
References: <257255@nixpkgs.nixlore.dev> <257255.rc1336850811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257255#discussion_r1338080875
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/feedreaders/newsboat/default.nix b/pkgs/applications/networking/feedreaders/newsboat/default.nix
> @@ -59,12 +59,12 @@ rustPlatform.buildRustPackage rec {
> [...]
>      description = "A fork of Newsbeuter, an RSS/Atom feed reader for the text console";
> -    maintainers = with maintainers; [ dotlambda nicknovitski ];
> -    license     = licenses.mit;
> -    platforms   = platforms.unix;
> +    maintainers = with lib.maintainers; [ dotlambda nicknovitski ];
> +    license     = lib.licenses.mit;
> +    platforms   = lib.platforms.unix;
>    };

> Happy to be pointed to resources for best practices in regards to "improving" packages to comply with them in future PRs.

From what I know we don't really have formal guide lines for the most part except for [nixpkgs-manual](https://nixos.org/manual/nixpkgs/unstable/) and https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md which I guess you both already know. The other things I know is basically some more experienced contributor told me at some point or I asked in the nixpkgs dev matrix channel and we came to some conclusion after discussing the topic.

Other then that I think it's fine to do it like this here but I would also be fine with having it for the entire meta scope.
