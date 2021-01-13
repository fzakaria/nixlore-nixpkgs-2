From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Adding new VSCode extensions
Date: Wed, 13 Jan 2021 01:05:44 +0000
Message-ID: <109120.rc556196593@nixpkgs.nixlore.dev>
In-Reply-To: <109120.rc556176912@nixpkgs.nixlore.dev>
References: <109120@nixpkgs.nixlore.dev> <109120.rc556176912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109120#discussion_r556196593
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-extensions/default.nix b/pkgs/misc/vscode-extensions/default.nix
> @@ -87,6 +87,40 @@ let
>          };
>        };
>  
> +      donjayamanne.githistory = buildVscodeMarketplaceExtension {
> +        meta = with lib; {

This is an important topic you bring on. This has come up before. Currently VSCode extension list is unordered. And deciding how it should be standardized and enforced is very relevant to allow the extensions list to grow orderly. I agree personal preferences can be very subjective with each person having their own and because of it would be very nice having a standard and following it.

I do not know or I do not understand what "treewide changes" mean. Can you elaborate more about it so I can better understand it?

Alphabetical order is usually a widely acceptable standard that does not require much explanation and it was my initial expectation of this being the standard method of ordering keys in sets because sets are ordered by keys in alphabetical order. Subjectively speaking, having metadata at top also did seem friendlier to me. "documentation" coming before "implementation" seems fine enough. It could be my conditioning at play. Alphabetical ordering seems easier/natural to me than other ordering methods. But important thing is that we agree on some ordering.

I expect VSCode extensions list to be eventually automated (like in #108583), so in the end it will likely follow an alphabetical order. I have normalized the whole list of extensions by alphabetical order and was waiting this PR to be merged before doing PR to normalize the extension list. But as you have some other preference than alphabetical order I'll scrap it.
