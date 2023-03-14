From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.strings: Prevent paths as inputs in some functions
Date: Tue, 14 Mar 2023 22:10:02 +0000
Message-ID: <221204.rc1136273949@nixpkgs.nixlore.dev>
In-Reply-To: <221204.patch.61012f6daf61@nixpkgs.nixlore.dev>
References: <221204@nixpkgs.nixlore.dev> <221204.patch.61012f6daf61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221204#discussion_r1136273949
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

```suggestion
    # Before 23.05, strings would be added to the store before comparing. This was too unexpected.
    if isPath pref then throw ''
      lib.strings.hasPrefix: The first argument (${toString pref}) is a path value, but only strings are supported.''
```

Leave a clue in case users encounter this in their code base, so they know something has changed here. It appears in the code block of the stack trace iirc. The exception message does not include the whole history, because I don't expect that to be productive. It could stick around for years being unnecessarily noisy.
