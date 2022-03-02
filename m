From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Throw an error for options without a type
Date: Wed, 02 Mar 2022 18:44:31 +0000
Message-ID: <162271.rc817995369@nixpkgs.nixlore.dev>
In-Reply-To: <162271.rc816651677@nixpkgs.nixlore.dev>
References: <162271@nixpkgs.nixlore.dev> <162271.rc816651677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162271#discussion_r817995369
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/option-declarations.section.md b/nixos/doc/manual/development/option-declarations.section.md
> @@ -27,9 +27,10 @@ The function `mkOption` accepts the following arguments.
> [...]
>  
> -:   The type of the option (see [](#sec-option-types)). It may be
> -    omitted, but that's not advisable since it may lead to errors that
> -    are hard to diagnose.
> +:   The type of the option (see [](#sec-option-types)). This
> +    argument is mandatory for nixpkgs modules. Setting this is highly
> +    recommended for the sake of documentation and type checking. In case it is
> +    not set, a fallback type with unspecified behavior is used.

Hmm yeah, maybe `raw` would be better, I can see a case to be made for either, though that's a discussion for the future.
