From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.strings: Prevent paths as inputs in some functions
Date: Tue, 14 Mar 2023 22:03:17 +0000
Message-ID: <221204.rc1136267188@nixpkgs.nixlore.dev>
In-Reply-To: <221204.patch.61012f6daf61@nixpkgs.nixlore.dev>
References: <221204@nixpkgs.nixlore.dev> <221204.patch.61012f6daf61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221204#discussion_r1136267188
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/strings.nix b/lib/strings.nix
> @@ -238,7 +243,12 @@ rec {
> [...]
>      # Input string
> -    str: substring 0 (stringLength pref) str == pref;
> +    str:
> +    # pref must be a string
> +    # str must be a string-like
> +    if isPath pref then throw ''
> +      lib.strings.hasPrefix: The first argument (${toString pref}) is a path, which is not supported''
> +    else (substring 0 (stringLength pref) str == pref);

```suggestion
    else
      substring 0 (stringLength pref) str == pref;
```

Nothing fits on screen anyway because of the large doc strings. Might as well improve readability.
