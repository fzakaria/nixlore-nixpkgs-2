From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.strings: Prevent paths as inputs in some functions
Date: Tue, 14 Mar 2023 22:10:53 +0000
Message-ID: <221204.rc1136274767@nixpkgs.nixlore.dev>
In-Reply-To: <221204.patch.61012f6daf61@nixpkgs.nixlore.dev>
References: <221204@nixpkgs.nixlore.dev> <221204.patch.61012f6daf61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221204#discussion_r1136274767
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/strings.nix b/lib/strings.nix
> @@ -276,7 +289,9 @@ rec {
>        => false
>    */
>    hasInfix = infix: content:
> -    builtins.match ".*${escapeRegex infix}.*" "${content}" != null;
> +    if isPath infix then throw ''
> +      lib.strings.hasInfix: The first argument (${toString infix}) is a path, which is not supported''

Same.
