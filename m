From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] lib: Use Nix's static scope checking, fix error message, optimize
Date: Thu, 22 Oct 2020 11:25:50 +0000
Message-ID: <101139.rc510084063@nixpkgs.nixlore.dev>
In-Reply-To: <101139.rc510065676@nixpkgs.nixlore.dev>
References: <101139@nixpkgs.nixlore.dev> <101139.rc510065676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101139#discussion_r510084063
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -616,7 +659,7 @@ rec {
>    fixupOptionType = loc: opt:
>      let
>        options = opt.options or
> -        (throw "Option `${showOption loc'}' has type optionSet but has no option attribute, in ${showFiles opt.declarations}.");
> +        (throw "Option `${showOption loc}' has type optionSet but has no option attribute, in ${showFiles opt.declarations}.");

Exactly. Scope checking will now find undeclared local variables, even if not used in any tests.
