From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] newsboat: 2.32 -> 2.33
Date: Tue, 26 Sep 2023 17:25:08 +0000
Message-ID: <257255.rc1337558777@nixpkgs.nixlore.dev>
In-Reply-To: <257255.rc1336850811@nixpkgs.nixlore.dev>
References: <257255@nixpkgs.nixlore.dev> <257255.rc1336850811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257255#discussion_r1337558777
X-GitHub-Login: afh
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

Thanks for the feedback, @Janik-Haag, much appreciated. I see your point, yet I've seeing `with lib` being removed from the meta section in other packages, e.g. gst123, openxcom. Might be an overzealous misunderstanding from my end.
Are there any explicit nixpkgs guidelines regarding `with lib`, etc. that you could point me to?
