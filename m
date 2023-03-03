From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strings: add escapeQuery for url encoding
Date: Fri, 03 Mar 2023 17:56:20 +0000
Message-ID: <219235.rc1124828019@nixpkgs.nixlore.dev>
In-Reply-To: <219235.patch.7089294f1006@nixpkgs.nixlore.dev>
References: <219235@nixpkgs.nixlore.dev> <219235.patch.7089294f1006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219235#discussion_r1124828019
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/strings.nix b/lib/strings.nix
> @@ -355,6 +355,23 @@ rec {
> [...]
> +
> +     Example:
> +       escapeURL "foo/bar"
> +       => "foo%2Fbar"
> +  */
> +  escapeURL = s:
> +    let
> +      table = builtins.mapAttrs (_: c: charToInt c) (import ./ascii-table.nix);

```suggestion
      table = import ./ascii-table.nix;
```
