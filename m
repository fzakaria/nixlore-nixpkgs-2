From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strings: add escapeQuery for url encoding
Date: Fri, 03 Mar 2023 17:44:30 +0000
Message-ID: <219235.rc1124813413@nixpkgs.nixlore.dev>
In-Reply-To: <219235.rc1123798867@nixpkgs.nixlore.dev>
References: <219235@nixpkgs.nixlore.dev> <219235.rc1123798867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219235#discussion_r1124813413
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

Currently the file would be imported every time the function is called. You can avoid that by η-reducing the `s` argument away, but it would still be imported twice if one uses both `charToInt` and `escapeURL`. If you bind it at the top of the file, it should only be imported once.
