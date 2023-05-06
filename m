From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/options: fix rendering of options with only a defaultText
Date: Sat, 06 May 2023 15:09:48 +0000
Message-ID: <230353.rc1186709495@nixpkgs.nixlore.dev>
In-Reply-To: <230353.rc1186708724@nixpkgs.nixlore.dev>
References: <230353@nixpkgs.nixlore.dev> <230353.rc1186708724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230353#discussion_r1186709495
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/options.nix b/lib/options.nix
> @@ -280,7 +280,7 @@ rec {
>                renderOptionValue opt.example
>              );
>          }
> -        // optionalAttrs (opt ? default) {
> +        // optionalAttrs (opt ? defaultText || opt ? default) {

Looks like we're not even testing `optionAttrSetToDocList`? I don't feel like looking into this, sorry
