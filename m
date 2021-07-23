From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib/modules: improve errors for `options`/`config`-mixups
Date: Fri, 23 Jul 2021 09:32:48 +0000
Message-ID: <131205.rc675429835@nixpkgs.nixlore.dev>
In-Reply-To: <131205.patch.5773ae93f75c@nixpkgs.nixlore.dev>
References: <131205@nixpkgs.nixlore.dev> <131205.patch.5773ae93f75c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131205#discussion_r675429835
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/options.nix b/lib/options.nix
> @@ -246,7 +246,7 @@ rec {
>    showDefs = defs: concatMapStrings (def:
>      let
>        # Pretty print the value for display, if successful
> -      prettyEval = builtins.tryEval (lib.generators.toPretty {} def.value);
> +      prettyEval = builtins.tryEval (lib.generators.toPretty { depthLimit = 10; } def.value);

IMHO: Let's disable throwing here explicitly, regardless of whether we want to throw by default or not.
