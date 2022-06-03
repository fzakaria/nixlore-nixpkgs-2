From: "klemensn" <klemensn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/utils: Let escapeSystemdPath be correct for more paths
Date: Fri, 03 Jun 2022 18:56:52 +0000
Message-ID: <171643.rc889250752@nixpkgs.nixlore.dev>
In-Reply-To: <171643.patch.27136a4743dc@nixpkgs.nixlore.dev>
References: <171643@nixpkgs.nixlore.dev> <171643.patch.27136a4743dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171643#discussion_r889250752
X-GitHub-Login: klemensn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/utils.nix b/nixos/lib/utils.nix
> @@ -40,10 +40,39 @@ rec {
> [...]
> +  # Many characters which aren't ASCII alphanumerics are incorrectly
> +  # passed through unescaped.
> +  escapeSystemd = str: let
> +    okRegex = builtins.match "[[:alnum:]_:\\./\\ +=\\\\,-]*";
> +    checked = traceIf (builtins.isString str && okRegex str == null)
> +      "Warning: `escapeSystemd` could not properly escape \"${str}\"" str;
> +    res = replaceStrings
> +      [ "/"     " "     "+"     "="     "\\"   ","    "-"     ]

I see a backslash here but no `testPaths` entry containing one, is that intentional?
