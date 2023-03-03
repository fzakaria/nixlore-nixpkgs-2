From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strings: add escapeQuery for url encoding
Date: Fri, 03 Mar 2023 17:55:48 +0000
Message-ID: <219235.rc1124827375@nixpkgs.nixlore.dev>
In-Reply-To: <219235.rc1123798867@nixpkgs.nixlore.dev>
References: <219235@nixpkgs.nixlore.dev> <219235.rc1123798867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219235#discussion_r1124827375
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/strings.nix b/lib/strings.nix
> @@ -355,6 +355,21 @@ rec {
> [...]
> +       escapeQuery "foo bar"
> +       => "foo%20bar"
> +  */
> +  escapeQuery = s:
> +    let
> +      list = [ "!" "#" "$" "&" "'" "(" ")" "*" "+" "," "/" ";" "=" "?" "@" "[" "]" " " "%" "." "<" ">" "\\" "^" "_" "`" "{" "|" "}" "~" ];
> +    in
> +      replaceStrings list (map (c: "%${lib.toHexString (charToInt c)}") list) s;

Ok I guess Nix does file caching anyway, so the remaining argument is to avoid code duplication.
