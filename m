From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.strings: Prevent paths as inputs in some functions
Date: Tue, 14 Mar 2023 22:43:23 +0000
Message-ID: <221204.rc1136312057@nixpkgs.nixlore.dev>
In-Reply-To: <221204.rc1136273949@nixpkgs.nixlore.dev>
References: <221204@nixpkgs.nixlore.dev> <221204.rc1136273949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221204#discussion_r1136312057
X-GitHub-Login: roberth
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

Right. Probably best to keep it simple and avoid unnecessary dissonance?
This can only be cured with poetry. Cue ChatGPT:

Here is a revised limerick about type coercions in programming:

Type coercion can be quite slick,
To convert data types that don't mix.
But if you're not careful,
Your code can be awful,
And bugs will give your code a big kick.
