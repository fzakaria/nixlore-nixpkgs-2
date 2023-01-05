From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] maintainers: make email optional
Date: Thu, 05 Jan 2023 17:15:09 +0000
Message-ID: <209165.rc1062706789@nixpkgs.nixlore.dev>
In-Reply-To: <209165.patch.0288ee587fa2@nixpkgs.nixlore.dev>
References: <209165@nixpkgs.nixlore.dev> <209165.patch.0288ee587fa2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209165#discussion_r1062706789
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/maintainers.nix b/lib/tests/maintainers.nix
> @@ -20,16 +20,20 @@ let
> [...]
>          # shouldn't happen since such errors will get fixed rather quickly
>          info=$(curl -sS https://api.github.com/users/${checkedAttrs.github})
>          id=$(jq -r '.id' <<< "$info")
>          echo "The GitHub ID for GitHub user ${checkedAttrs.github} is $id:"
>          echo -e "    githubId = $id;\n"
> +      '' ++ lib.optional (checkedAttrs.email == null && checkedAttrs.github == null && checkedAttrs.matrix == null) ''
> +        echo ${lib.escapeShellArg (lib.showOption prefix)}': At least one of `email`, `github` or `matrix` must be specified, so that users know how to reach you.'
> +      '' ++ lib.optional (checkedAttrs.email != null && lib.hasInfix "noreply.github.com" checkedAttrs.email) ''

```suggestion
      '' ++ lib.optional (checkedAttrs.email != null && lib.hasSuffix "noreply.github.com" checkedAttrs.email) ''
```
