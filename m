From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] `types.path`: Do not allow lists of strings
Date: Fri, 30 Dec 2022 21:56:49 +0000
Message-ID: <208168.rc1059529665@nixpkgs.nixlore.dev>
In-Reply-To: <208168.patch.d103811173b7@nixpkgs.nixlore.dev>
References: <208168@nixpkgs.nixlore.dev> <208168.patch.d103811173b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208168#discussion_r1059529665
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/strings.nix b/lib/strings.nix
> @@ -798,10 +798,33 @@ rec {
> [...]
> +     except for external types, for which we return false.
> +  */
> +  isMoreCoercibleToString = x:
>      elem (typeOf x) [ "path" "string" "null" "int" "float" "bool" ] ||
> -    (isList x && lib.all isCoercibleToString x) ||
> +    (isList x && lib.all isMoreCoercibleToString x) ||
> +    x ? outPath ||
> +    x ? __toString;

Can we reuse `isSimpleCoercibleToString` here?
