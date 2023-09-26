From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] newsboat: 2.32 -> 2.33
Date: Tue, 26 Sep 2023 08:44:26 +0000
Message-ID: <257255.rc1336850811@nixpkgs.nixlore.dev>
In-Reply-To: <257255.patch.df70b260cede@nixpkgs.nixlore.dev>
References: <257255@nixpkgs.nixlore.dev> <257255.patch.df70b260cede@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257255#discussion_r1336850811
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

why are you removing `with lib;` here? In this scope it's fine we just don't want it in the entire package scope so at start of the file
