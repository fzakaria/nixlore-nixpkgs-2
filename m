From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.strings: Prevent paths as inputs in some functions
Date: Wed, 15 Mar 2023 00:22:35 +0000
Message-ID: <221204.rc1136390425@nixpkgs.nixlore.dev>
In-Reply-To: <221204.patch.61012f6daf61@nixpkgs.nixlore.dev>
References: <221204@nixpkgs.nixlore.dev> <221204.patch.61012f6daf61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221204#discussion_r1136390425
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/strings.nix b/lib/strings.nix
> @@ -205,7 +207,20 @@ rec {
> [...]
> -  normalizePath = s: (builtins.foldl' (x: y: if y == "/" && hasSuffix "/" x then x else x+y) "" (stringToCharacters s));
> +  normalizePath = s:
> +    warnIf
> +      (isPath s)
> +      ''
> +        lib.strings.normalizePath: The argument (${toString s}) is a path value, but only strings are supported.
> +            Path values are always normalised in Nix, so there's no need to call this function on them.
> +            This function also imports the path into the Nix store and returns the store path, the same as "''${path}" will, which may not be desired.

```suggestion
            This function also copied the path to the Nix store and returns the store path, the same as "''${path}" will, which may not be what you want.
```

Import is a loaded term around here, and may produce the wrong associations. Let's stick to more everyday words.

Desired - by whom? Passive voice sometimes obscures what you may want to say. What is the desired message here?
