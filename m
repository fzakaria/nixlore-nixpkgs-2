From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.strings: Prevent paths as inputs in some functions
Date: Tue, 14 Mar 2023 22:23:05 +0000
Message-ID: <221204.rc1136286264@nixpkgs.nixlore.dev>
In-Reply-To: <221204.rc1136273949@nixpkgs.nixlore.dev>
References: <221204@nixpkgs.nixlore.dev> <221204.rc1136273949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221204#discussion_r1136286264
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/strings.nix b/lib/strings.nix
> @@ -238,7 +243,12 @@ rec {
> [...]
>      pref:
>      # Input string
> -    str: substring 0 (stringLength pref) str == pref;
> +    str:
> +    # pref must be a string
> +    # str must be a string-like
> +    if isPath pref then throw ''
> +      lib.strings.hasPrefix: The first argument (${toString pref}) is a path, which is not supported''

Sounds good, but "only strings are supported" isn't entirely correct, all `stringLike` values (including `outPath`, `__toString`) are supported, except paths. Maybe that's good enough though
