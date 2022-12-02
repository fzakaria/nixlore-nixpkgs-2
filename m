From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/modules: Add context to the "option does not exist" error
Date: Fri, 02 Dec 2022 13:24:23 +0000
Message-ID: <204086.rc1038140084@nixpkgs.nixlore.dev>
In-Reply-To: <204086.rc1038136315@nixpkgs.nixlore.dev>
References: <204086@nixpkgs.nixlore.dev> <204086.rc1038136315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204086#discussion_r1038140084
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -284,7 +284,18 @@ rec {
> [...]
>              firstDef = head merged.unmatchedDefns;
> -            baseMsg = "The option `${showOption (prefix ++ firstDef.prefix)}' does not exist. Definition values:${showDefs [ firstDef ]}";
> +            baseMsg =
> +              let
> +                optText = showOption (prefix ++ firstDef.prefix);
> +                defText =
> +                  builtins.addErrorContext
> +                    "while evaluating the error message for definitions for `${optText}', which is an option that does not exist"

The final message may never be produced.
